#!/bin/bash
# Undoes tools/add-google-signin.sh (used if the sign-in libraries do not build, so the app still builds).
J=android/app/src/main/java/com/coldlogic/planner
G=android/app/build.gradle
rm -f $J/GoogleSignInPlugin.java
[ -f $J/MainActivity.java ] && sed -i '/GoogleSignInPlugin/d' $J/MainActivity.java
sed -i '/androidx.credentials:credentials/d;/identity.googleid:googleid/d' $G
rm -f /tmp/google_on
echo "Google sign-in removed"
