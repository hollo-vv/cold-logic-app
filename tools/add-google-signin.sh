#!/bin/bash
# Adds native "Sign in with Google" (Android Credential Manager) as a Capacitor plugin named GoogleSignIn.
# Run from the repo root after `npx cap add android` (and after the widgets and SMS steps, if any).
# Safe to run again. CRED_VER picks the Credential Manager version (older Capacitor builds need 1.3.0).
# It needs no google-services.json: the app passes the Web client ID to the plugin at runtime.
set -e
J=android/app/src/main/java/com/coldlogic/planner
G=android/app/build.gradle
[ -d "$J" ] || { echo "Java folder not found"; exit 1; }

cat > $J/GoogleSignInPlugin.java <<'EOF'
package com.coldlogic.planner;

import android.app.Activity;
import android.os.CancellationSignal;
import androidx.core.content.ContextCompat;
import androidx.credentials.ClearCredentialStateRequest;
import androidx.credentials.Credential;
import androidx.credentials.CredentialManager;
import androidx.credentials.CredentialManagerCallback;
import androidx.credentials.CustomCredential;
import androidx.credentials.GetCredentialRequest;
import androidx.credentials.GetCredentialResponse;
import androidx.credentials.exceptions.ClearCredentialException;
import androidx.credentials.exceptions.GetCredentialCancellationException;
import androidx.credentials.exceptions.GetCredentialException;
import androidx.credentials.exceptions.NoCredentialException;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.google.android.libraries.identity.googleid.GetSignInWithGoogleOption;
import com.google.android.libraries.identity.googleid.GoogleIdTokenCredential;

@CapacitorPlugin(name = "GoogleSignIn")
public class GoogleSignInPlugin extends Plugin {

    @PluginMethod
    public void signIn(final PluginCall call) {
        final String clientId = call.getString("webClientId");
        final Activity act = getActivity();
        if (clientId == null || clientId.isEmpty() || act == null) {
            call.reject("not configured");
            return;
        }
        try {
            CredentialManager cm = CredentialManager.create(act);
            GetSignInWithGoogleOption opt = new GetSignInWithGoogleOption.Builder(clientId).build();
            GetCredentialRequest req = new GetCredentialRequest.Builder().addCredentialOption(opt).build();
            cm.getCredentialAsync(
                act,
                req,
                new CancellationSignal(),
                ContextCompat.getMainExecutor(act),
                new CredentialManagerCallback<GetCredentialResponse, GetCredentialException>() {
                    @Override
                    public void onResult(GetCredentialResponse result) {
                        Credential c = result.getCredential();
                        if (c instanceof CustomCredential
                            && GoogleIdTokenCredential.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL.equals(c.getType())) {
                            try {
                                GoogleIdTokenCredential g = GoogleIdTokenCredential.createFrom(((CustomCredential) c).getData());
                                JSObject o = new JSObject();
                                o.put("idToken", g.getIdToken());
                                call.resolve(o);
                            } catch (Exception e) {
                                call.reject("bad credential");
                            }
                        } else {
                            call.reject("unexpected credential");
                        }
                    }

                    @Override
                    public void onError(GetCredentialException e) {
                        if (e instanceof GetCredentialCancellationException) {
                            call.reject("cancelled");
                        } else if (e instanceof NoCredentialException) {
                            call.reject("no google account on this phone");
                        } else {
                            call.reject("sign-in failed");
                        }
                    }
                });
        } catch (Exception e) {
            call.reject("sign-in failed");
        }
    }

    @PluginMethod
    public void signOut(final PluginCall call) {
        final Activity act = getActivity();
        if (act == null) {
            call.resolve();
            return;
        }
        try {
            CredentialManager cm = CredentialManager.create(act);
            cm.clearCredentialStateAsync(
                new ClearCredentialStateRequest(),
                new CancellationSignal(),
                ContextCompat.getMainExecutor(act),
                new CredentialManagerCallback<Void, ClearCredentialException>() {
                    @Override
                    public void onResult(Void result) {
                        call.resolve();
                    }

                    @Override
                    public void onError(ClearCredentialException e) {
                        call.resolve();
                    }
                });
        } catch (Exception e) {
            call.resolve();
        }
    }
}
EOF

# Register it in MainActivity without touching anything else already registered there
# (widgets, SMS reader). Safe to run more than once.
MA=$J/MainActivity.java
if [ -f "$MA" ] && grep -q "registerPlugin(GoogleSignInPlugin.class)" "$MA"; then
  echo "GoogleSignIn already registered"
elif [ -f "$MA" ] && grep -q "super.onCreate(savedInstanceState);" "$MA"; then
  sed -i 's/^\( *\)super\.onCreate(savedInstanceState);/\1registerPlugin(GoogleSignInPlugin.class);\n\1super.onCreate(savedInstanceState);/' "$MA"
else
  # Plain Capacitor MainActivity (empty, or Kotlin): write a fresh one that keeps the other plugins.
  rm -f $J/MainActivity.kt
  R=""
  [ -f $J/ColdWidgetPlugin.java ] && R="$R        registerPlugin(ColdWidgetPlugin.class);\n"
  [ -f $J/SmsReaderPlugin.java ] && R="$R        registerPlugin(SmsReaderPlugin.class);\n"
  R="$R        registerPlugin(GoogleSignInPlugin.class);"
  printf 'package com.coldlogic.planner;\n\nimport android.content.Intent;\nimport android.os.Bundle;\nimport com.getcapacitor.BridgeActivity;\n\npublic class MainActivity extends BridgeActivity {\n    @Override\n    public void onCreate(Bundle savedInstanceState) {\n%b\n        super.onCreate(savedInstanceState);\n    }\n\n    @Override\n    protected void onNewIntent(Intent intent) {\n        super.onNewIntent(intent);\n        setIntent(intent);\n    }\n}\n' "$R" > "$MA"
fi
grep -q "registerPlugin(GoogleSignInPlugin.class)" "$MA" || { echo "could not register the sign-in plugin"; exit 1; }

# Libraries (Google Maven)
if ! grep -q "androidx.credentials:credentials:" $G; then
  CV="${CRED_VER:-1.5.0}"
  sed -i "0,/^dependencies {/s//dependencies {\n    implementation \"androidx.credentials:credentials:$CV\"\n    implementation \"androidx.credentials:credentials-play-services-auth:$CV\"\n    implementation \"com.google.android.libraries.identity.googleid:googleid:1.1.1\"/" $G
fi
grep -q "androidx.credentials:credentials:" $G || { echo "could not add the sign-in libraries"; exit 1; }
touch /tmp/google_on
echo "Google sign-in plugin added"
