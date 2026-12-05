#!/bin/bash
# Adds an on-device bank-SMS reader (READ_SMS) as a Capacitor plugin. Run from the repo root after the widgets step.
# Exits non-zero on any problem; tools/remove-sms.sh undoes it if the build fails.
set -e
J=android/app/src/main/java/com/coldlogic/planner
M=android/app/src/main/AndroidManifest.xml
[ -d "$J" ] || { echo "Java folder not found"; exit 1; }
rm -rf /tmp/sms-backup; mkdir -p /tmp/sms-backup
cp $M /tmp/sms-backup/AndroidManifest.xml
if [ -f $J/MainActivity.java ]; then cp $J/MainActivity.java /tmp/sms-backup/MainActivity.java; fi

cat > $J/SmsReaderPlugin.java <<'EOF'
package com.coldlogic.planner;

import android.Manifest;
import android.database.Cursor;
import android.net.Uri;
import com.getcapacitor.JSArray;
import com.getcapacitor.JSObject;
import com.getcapacitor.PermissionState;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.annotation.Permission;
import com.getcapacitor.annotation.PermissionCallback;

@CapacitorPlugin(name = "SmsReader", permissions = { @Permission(strings = { Manifest.permission.READ_SMS }, alias = "sms") })
public class SmsReaderPlugin extends Plugin {
    private boolean ok() {
        return getPermissionState("sms") == PermissionState.GRANTED;
    }

    @PluginMethod
    public void check(PluginCall call) {
        JSObject o = new JSObject();
        o.put("granted", ok());
        call.resolve(o);
    }

    @PluginMethod
    public void request(PluginCall call) {
        if (ok()) {
            JSObject o = new JSObject();
            o.put("granted", true);
            call.resolve(o);
        } else {
            requestPermissionForAlias("sms", call, "permDone");
        }
    }

    @PermissionCallback
    private void permDone(PluginCall call) {
        JSObject o = new JSObject();
        o.put("granted", ok());
        call.resolve(o);
    }

    @PluginMethod
    public void read(PluginCall call) {
        if (!ok()) {
            call.reject("denied");
            return;
        }
        long since = call.getLong("since", 0L);
        int limit = call.getInt("limit", 300);
        JSArray arr = new JSArray();
        Cursor c = null;
        try {
            c = getContext().getContentResolver().query(
                Uri.parse("content://sms/inbox"),
                new String[] { "_id", "address", "body", "date" },
                "date > ?",
                new String[] { String.valueOf(since) },
                "date DESC LIMIT " + limit);
            if (c != null) {
                while (c.moveToNext()) {
                    JSObject m = new JSObject();
                    m.put("id", c.getString(0));
                    m.put("address", c.getString(1));
                    m.put("body", c.getString(2));
                    m.put("date", c.getLong(3));
                    arr.put(m);
                }
            }
        } catch (Exception e) {
            call.reject("read failed");
            return;
        } finally {
            if (c != null) c.close();
        }
        JSObject out = new JSObject();
        out.put("messages", arr);
        call.resolve(out);
    }
}
EOF

W=""
if [ -f $J/ColdWidgetPlugin.java ]; then W="        registerPlugin(ColdWidgetPlugin.class);"; fi
rm -f $J/MainActivity.kt
cat > $J/MainActivity.java <<EOF
package com.coldlogic.planner;

import android.content.Intent;
import android.os.Bundle;
import com.getcapacitor.BridgeActivity;

public class MainActivity extends BridgeActivity {
    @Override
    public void onCreate(Bundle savedInstanceState) {
$W
        registerPlugin(SmsReaderPlugin.class);
        super.onCreate(savedInstanceState);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
    }
}
EOF
grep -q "android.permission.READ_SMS" $M || sed -i "s#</manifest>#    <uses-permission android:name=\"android.permission.READ_SMS\" />\n</manifest>#" $M
touch /tmp/sms_on
echo "SMS reader added"
