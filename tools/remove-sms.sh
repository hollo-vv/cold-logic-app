#!/bin/bash
# Undoes tools/add-sms.sh (used when the SMS code does not build).
J=android/app/src/main/java/com/coldlogic/planner
M=android/app/src/main/AndroidManifest.xml
rm -f $J/SmsReaderPlugin.java
[ -f /tmp/sms-backup/AndroidManifest.xml ] && cp /tmp/sms-backup/AndroidManifest.xml $M
if [ -f /tmp/sms-backup/MainActivity.java ]; then cp /tmp/sms-backup/MainActivity.java $J/MainActivity.java; else sed -i '/SmsReaderPlugin/d' $J/MainActivity.java; fi
rm -f /tmp/sms_on
echo "SMS reader removed"
