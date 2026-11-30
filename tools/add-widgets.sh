#!/bin/bash
# Adds four Android home-screen widgets to the generated Capacitor project.
# Run from the repo root after "npx cap add android". Exits non-zero on any problem so the workflow can fall back.
set -e
PKG=com.coldlogic.planner
J=android/app/src/main/java/com/coldlogic/planner
R=android/app/src/main/res
M=android/app/src/main/AndroidManifest.xml
[ -d "$J" ] || { echo "Java folder not found"; exit 1; }
ls $J/MainActivity.* >/dev/null
rm -f $J/MainActivity.kt
mkdir -p $R/layout $R/xml $R/drawable $R/values

# --- notification small icons (one per type) ---
cat > $R/drawable/ic_stat_general.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M12 2.8L21.2 19.6H2.8Z"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M12 2.8V19.6"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
</vector>
XMLEOF
cat > $R/drawable/ic_stat_ai.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M12 6.5V9.2"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M16.6 8.9l-2.4 1.5"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M16.6 15.1l-2.4-1.5"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M12 17.5v-2.7"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M7.4 15.1l2.4-1.5"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M7.4 8.9l2.4 1.5"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M8.9 12a3.1 3.1 0 1 0 6.2 0a3.1 3.1 0 1 0 -6.2 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M10.1 4.6a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M17.0 8.3a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M17.0 15.7a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M10.1 19.4a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M3.1999999999999997 15.7a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
    <path
        android:pathData="M3.1999999999999997 8.3a1.9 1.9 0 1 0 3.8 0a1.9 1.9 0 1 0 -3.8 0"
        android:fillColor="#FFFFFFFF"/>
</vector>
XMLEOF
cat > $R/drawable/ic_stat_system.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M12 2.6l8.4 4.8v9.2L12 21.4l-8.4-4.8V7.4z"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M12 7.6l4.4 2.5v4.8L12 17.4l-4.4-2.5v-4.8z"
        android:fillColor="#FFFFFFFF"/>
</vector>
XMLEOF
cat > $R/drawable/ic_stat_alert.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M7.6 7.6a6.4 6.4 0 0 0 0 8.8"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M16.4 7.6a6.4 6.4 0 0 1 0 8.8"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M4.2 4.2a11.2 11.2 0 0 0 0 15.6"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M19.8 4.2a11.2 11.2 0 0 1 0 15.6"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M9.3 12a2.7 2.7 0 1 0 5.4 0a2.7 2.7 0 1 0 -5.4 0"
        android:fillColor="#FFFFFFFF"/>
</vector>
XMLEOF
cat > $R/drawable/ic_stat_reminder.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M5.2 12a6.8 6.8 0 1 0 13.6 0a6.8 6.8 0 1 0 -13.6 0"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M12 8v4.4l2.8 1.6"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M5.2 3.6A10.6 10.6 0 0 0 2.4 8"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M18.8 3.6A10.6 10.6 0 0 1 21.6 8"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
</vector>
XMLEOF
cat > $R/drawable/ic_stat_security.xml <<'XMLEOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:pathData="M1.8 12C4.6 7.4 8.2 5.2 12 5.2s7.4 2.2 10.2 6.8C19.4 16.6 15.8 18.8 12 18.8S4.6 16.6 1.8 12z"
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="2.4"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:fillColor="#00000000"/>
    <path
        android:pathData="M8.4 12a3.6 3.6 0 1 0 7.2 0a3.6 3.6 0 1 0 -7.2 0"
        android:fillColor="#FFFFFFFF"/>
</vector>
XMLEOF
base64 -d > $R/drawable/ic_large_general.png <<'B64EOF'
iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAIAAABt+uBvAAAfLElEQVR42q1dWbNdV3Hu7r33uYNk
W4MLCeMLWJaFJEsyliwPgDEVDEWwCYMdVyWVch6Tt7zkR6QqT3njLc9U4RAIxCQkBQUkGGNsgwcJ
PMjG2IBAjgfdaQ/95WFN3escxYLKtXx17xn22atX99dfT0u8Y8ceIiIiZmYSYmIWDr+Hx0iYEZ8i
Jpb4HDETUXoxERHlNxIzg+I7wtP5Z4pPEDEj/ILwAChcBuGOCBy+MQFEBAKImUAIL1Gi+Ez5RkRQ
5B/SG4mIEF4PEAFKABE0XBXpBwIAgMAa3tRG6VAQBxExxXUIMREJMxFJFAELRwnEN6VFc/zVXoGj
XJBkk0RMSShEJEREAiZG/AyAmYMsACJhUsSbISZlMOLPDQAOQgQ0PIh4GQbAzMwAMSmAJP64RWAi
kAQxx/2hsF/EYITNozYuiLOIsqDK70abkt6wMNn/xKhO3HViDrIRo0dJsklYeTlEQgRmIggIxBLW
y8TUMANRlRriqB8clS8IlwQMDgrDSfxBSkFU+VdC3gqi8EnQuKsaNopImRlKhDauPOoCJ5MRiZIT
yprFwhQ/KhpN+YEpq1VUu6B58cFsemldWZzhLlmYQJCwfQRhDlsudtdJiYOigZNCcNIVYiJo2BRA
iZgQZKfBepmjVUZFATGThpsRCu9gEKKtB1lSS5zVIK2KpCBMUafwd0MOntKzUWE4WpRDH+aiKMEg
isjjPUnQCAl3zhJuT5LJUYKnJqwICBiX4CkoDJRZAlIxCwAmQtyOYEDIJmjERlHUQY+Yik4yIZmY
GONKwslCIpECTBGtqGCWsAGc9EAGqSAeliTGAmGwjwSr4oLP8YIZlwPoE1ET1hHRPAs+2FIQU7p2
XGcClmJZKMoS9QhxSYosoyBxtGJhpugRZ3iWgjvZdyU8ogLJ3sqi9OJOJKvkYm6UxMFh6UIBFCVu
tlBybUSsye2FRTYc1AERgpO5BWfHCePjZxNA2VuaF2ZlIURHEKE6PgUmUuI2GBQXR5whKUjHYq9w
MaliVkEFzLYX50XEQgX3I3hbl58wDEGRgwZxQp2E8khqkkhCcHUZpTU8m1UNFJ000sWCSZmLRz3K
MmIvviRdbvNNJvOofJlk1SGDR1ZAVl+Sgkh04CzmlrLaMds7DcBrZUNRLERMUGLh7IEZRNHPIzII
JRICESsylgecCXidgAd5J4JQgoYkPMqgE/Yl+lLSlot4ggOLOy5kiFFBa4kvLxwpA641tEwW7SWS
fGE9vhMYEF8IZIsUSvsZ+FQ0qEBVGByWE9fHTAq2YMYUrSdDUdLjhD4Wj8L9KQkHfwdujb9hx1Ac
bBe6KGltUmhRJdDEM4PIkVlW9mXRsSXBhGUSwCJIbj7y38SW0u4Gzx3fEih1huIk2OjzwOH1QV7w
0FN8AcXNgCLuUr4CMVPLjkVzUoBClDnhkXFOUl7I4VfrtDLFYWS1jJ7UMEaJqBT8V6Q3+WWRT4e7
17hvQNbUSGIK4gQ5JqApAohaSdmIsrcMbi4SpkIllQOBEmIFoeViWEVGhttZzy6FHLKVo4FnTyCl
BCLZrJyaEbGEiIKLOySyBJuJG0b0v2ycMFgIxKRBUUGZGAW2GJ13QiuCZHFEeRXGnAINJKYGDtSM
2xRh+SCDaxlxsZwUFrEQW90zxmk8mhOo4UdxUyUpJxL2UoqUGETCrAAzN8HxFv8VLTb+hhgZRG3M
Ei9f2WElPKoYs0FpyjYJotZta3HIXALP8HMUkxCRi04KQouhO0YZ2Xo3Q7JRdiGRuoznxAKEOBYN
h30P78mePtsUAsImLpWsC9lzFzijEmdElq3ESFwx3U1Etkj/2wIyLGzTEgWDUlRmYSqE9Skcz1Rb
yDKGHIWQ1aasfzkYjTGZFHAghDcqiJmb6JeR3XwQrzIEMSwvbohQVKYCnUyNzDcJmY3CgHK8SQSg
5RR5WaGYgMIandOjFL4a8pidGhUSaKJZSgTSoVF0OFyi0kCBQvCVnUriJxH5iZQgYBQbSmqSvTgM
MBM71piSRJFtIsJ1YUyUJGXyQZWMCpgIm6Uy24At401Om4kFMwP8hSst8GU2CLOZkcgOAlqkZUXz
4Lxa5Fg0XWdeRmSYTmIJwqTJspCdWUpUxRimLdpDZhszMFfqYWTHxByDUOHi8nOk4Uhkij0NgqPC
9MT3C36EJQHZQST6CCiil9Mc2IO1aAnSR2mRESNS7ODPACpeMe6PMGkQVMwSUeBBJhmYw4rCmOMr
pKzcUGcu9pJTY5wAhusIVoKBMRUelFKOIXcY3Ktw3mcmDjFEym4wkRIJh9wp8wJUMVG7jUhzLFrY
YCLvHMWBlBeI+0KE1pAZrtyQDUy9Bhl5Jp6d89klXeHIUbIr4bTQfCW4eCUhDod0qDBRQyGZEROh
Bq5Sipq4Bp2S3TY5jWRNjvBQzHJzStIZ4GJuLfowudUZqC0uPwO2DS9y4tXkE9noo5MRCRvsyggg
TDRhJCLhlqKaN8GRp52K8gGHDHxcEbNaZWGvRyk3Vph5kWsBssCIhEiTmgUKhtbk7INkxEvC5nAK
Ahk+nCIVm/FgG9yxS7TlZIhxYiwy6TTquLp8FRFtbL3ZSCsSeVDQo5KBIDAAlmAGRQuQnJvVgbgt
UQCckvSZGAWhpeR9yljHRC4VL0ZUcWCudCkJjk3EwKb+Y91c8mt1QBefDdYtBrtA2rVLn7z1rw9f
dycTnTn33W8/+o+TjsKiAEkTUosGmKk4N85rpXk9YiJFyl2SRv9l3gaE7JxG/bLYxEygZueOPUQi
sZwjiSNLSoAEiMmLlFzQ4Kg1LCXmYAnZW84FtfAcWzoukvVUmFlEhmHrE7f/1UdO3gu0bTs7uHak
kR0/e/kHXTuzeBfTt9mrloRSySQZ5pGjOhO4l1CiRLIp6CPOYVp5F8RFj46EuHSQzYNQzmEnzfJ5
7CidlPQQJpbCFGIGToiFWaQZp/5dew6cOHT32xu9QlX14kZ/4tDH9+25bpx6aZp80fROScIuEU+1
B1XRxXA8sXBasuL5cQsDZFKlxVObmoxx9uTJtqE2poDGGW5IuArbY3AvTCxBPSVIWRS47fjnl5eW
AQ0XUejy0sptx7+gqhwzwhLXEFSPS+FAqP70oP/E8+U8H4OX0MeQmRJnxe8mW1NytvYSJsuc64VG
lSwVNHuYg33hmMkWMS4//NBIM4xba/tvPHbDx/phkFBTIhJu+mE4dsPH1vYfG8atoEQSlIfy0m22
1yBdyTsYuk9UbpXt/+y0wZSqErhH+HCBPFEVd5P9uQRq7DOpxYHlaESS9khJ8EdjkSR9ue34fV3b
qapNTii0a7vbT9wXdIcNY2V7OUsm7E6SuEy5dTq1C67iG2s6KTFqCgxmCwzqGUqdL8pkCVRl85X5
FYCX2P7ALNL2w9bBtdOH3ndLP/SSGWZUIumH/ob33XJw7fQwbIq0nODfhEC1jDjZoNFVj0cmheMR
l6v8O5lgkW2ZykqGTZbCyt/VJwy1tvl6c9NCya0nBxm0HbNu+fYT9ws3prHAKhGEm9tP3N91y7HQ
mtWHOfH3AtXkUlCWixjt9r0VRjq+JGSyoEIVLlU6Yv5YDMuGWjDLbpHPIHIpmsQNb6Tph80jBz66
9u7D/dCzVx+rRGv7Dx85cGc/bjbSVKDjmnDMvpN/IHsun2LhShQ0t5zobixyW1MhrnWKnXpRpacm
t+gqsa4OQEIkwqyqq8u7Th/7LFRtpmPuC4CevvFzO5Z3KSbhzNdYjOIbnXWFJ68KXFmTLczN0Roy
hQbycRhXDp8qQsY2mih4bRHJ3IRnSTH1LU0/bp049Il9e9b6cVioPumOpR+HfVevHb/h7n7YYml8
qdJVUIhN2wWTNzFXJ3AVBFpQUTAlhHxzIK9p5QMY1gUGjlkVjiuhsxOytTliZpmmYdeV+08e+fQ0
TdZxXkJGPI3TyaP37L5i/zQNmTeQy3A6p+otKFNi43NQhASwrXU7WwNFvksFohfkQAu0WImT/9vo
lFU4r93BDck49aeO3Lv7yr3jNDK9k4CIx2ncfeXek0fvGadeuPHtA5VXtWTGFns9VbGtF0x1ycn7
N2EvbyLvtyqnVr0shjELXab1rJwiPRnHft+e647f8Ef9MBq6zgrPg1Tts/0wHr/h4/v2HBjGbUMI
2Df1zSHFHHKWbkB23iXVg9y7cpuJXb6xM1soIScZrqTorms6o6gGQ2JWnW658bOryzsmHUNPXCPN
W+u/u7h+oZE2NFQ20l7cuPDW+oVGmlDimnRcXd5xy42fAaacV/BU1jsjF285zrbA2VSLgesVtC6Q
HCDMUYM5hDJdnP5loDlGzhSi9rX9Nx4+8GEbWLDIk2e+ubV9UST2/YjwZv/2k2cfjimhFHwcvu4j
1+472g+bUvpwXYjg3LTtoCy5RVMby0ZWuWp2iiBzJTXjBkCLbG2OaaOiSbxYs0DCcuuxz8/aTmNH
rnbd7LXzz/385R/MuhVFpog0a1d+/tIPXvvt813XARqCj1nX3Xrs88wC9vG1tzAm99jcttYmiAQT
NbggtsF6hDeC4Vqj2NXlwN5g2QGivzth6YeN69dOX7/2wb6PgQUTE/TxM98Yxm0WH2pIM4zbP372
GxyT55E3Xr928/Vrp/t+Iyog5ivMxQcVNQFTDS8OXWFVBO6C4mzC9dWU7KOry9XbURotF+B6sjCF
dt3q6eOfT83jpNBuNjv36k/P/fLx2WwVHqQBnc1Wz736+LnXnu5ms6RxIOZbj31u1q0olEtJo0Lo
xfdoFIZK/xlqklLpnSz2rbmEDdtMYxCGMefqHUvIjXXExCL9sHHkwJ3X7rthiIEFhGUYhx8/+/XU
mLiAAQH62DNfG8ZBODRRyzD0a/sPHbnuzn7Y4NK+5miMKb/TPCj65hj20ARXwsQlBeS11f6K6jMW
RQlVjZR4msYdy7tO3/gnOaehwKzrfv7SI6+eP9u1y0q6KMrQrl159fyZn7/0yKzrNCnppHr6xs+u
Lu+adORsSZe+nUstbsEbeMEVxGugrf4DsXqWFKoimvYzYGAtllFiwY6Z+2HzxAc++a497xliYIFG
ms2t9cef/bpIQ6nhcpGgIdw8fuYbm9vrjTRRicbhXXvfc9MHPtEPm8yNdRV+qVhkYqg+gu3KLmli
MHyJcwNNVNs5XUGBpIVGzvbeeBz7PVe++9TRe4YxBhYAZl379PPfPv/6S207i6pR33moY0xtu3T+
9Zeefu47s65FqhYP43Tq6L27r7xmHLfL3bKdWyGy61h8qzFkKCup7gQOpDGnQdmq4XGnbG9lbqAw
OGOYBvM49aeOfuaqnbtDYAFC27RvvHXhibMPt+0MqgQsMrE8eKNNM3viZ9984+3Xm6YNFZ1pGq/a
ufvU0XuHaTv3lPuleTSx2zknRtPvESdZrAhlDl/j7sWhkMUA5CQF1xYJyxL6YWvf1def+MDd/TBK
Up+maZ44+8033v5N0wT3FOeQKvkEfVFo27RvvPWrJ84+3LZNVqJ+GG86dPf+vdf3w5ZhbWX1qG5q
3tUaIcG/30KShPmpanGctrAoL+YwNK1sEWQjgfF427EvrC6vTlMILHTWdudff+Wp5/6j61ZURwoI
BGBhKghKBFWddStPPfefv73watcG3sjTNK4ur956/AuK0TkTwIoD2QtXMMQVDhUzgNFCYuRGMTiH
7gKxOHM2D+PlyXn1Ie77jffuP37kwEe2+0GkSVolP3rmaxtbb8Y4C0qKS3gxpPG3SVjWN9/40TNf
bXLwIc12Pxw98JH37j++3W+E6RWq0CStM1/IbSEWwQXlcmu8jGDOE3Gti8jGlztJqEYzlL1LQ37M
8qGbHujaNgcWs272yq/Pnn3xe10XdCqMBCoWu2eNs4FKk06zbuXMi9975dc/67qlHHx0bfehmx4Q
lpgMMPjgURJ2M4vGomLIqLxEBGn4Nad5RtDcovNOWEWCUU2kVuet7fVD77/j4HtPbufAglkx/fCp
h4ZxO1SBy7WglxCPKoFIQ89OP27+8KmHKHFoYdnu+4PvPXnofXf0/UWWwmqNFFAhTFmSWZRF7sqX
SQUjsaEofYYZEMWcAFF0x5u96rjUrdxx0wP5PQqddbPnXn7s+Vce67oVnaYkH1XFIhUCAapIO6Kq
01K38vwvfvTcLx6bdbOUPwKI7rjpgVm3Cp2M7WQql3UBl9QpzHl6cx2p4NtBOS6B8fFzy/PI+wEw
83a/fvyGu9f2H0qBBQlL3/eP/PTLoZELFMZtFaogJdLKrBHpIwAFIQkKgD7yk4dyHS0HH8cOfnxr
ez0O1FWYX+tUvaIakeAMJIzTgsyFo7ThrAge8yzqp7b0KLVpGnau7r39pvunKQcW01LXPfPCd175
9bNdt6I6EQikmmS6wImBCKpBMhSogKpq1y2/8punn3nhu0tdp5hy8HHHift3ru6ZpiEDkdnCSqfg
dcqygAV0IBiulaYljTD6kjURxXCTeiY3B2bZGjZOHb1n355rhmEIo4SNtBc3337kqX9qpFFMwX+H
O1UUK5pzYolIaNCj8HnK3Dzy04fWNy+GDCSzDMOw7+r3nDx67/awnmIDsvfmdarCqYqoeDgHCSq6
7GHMXy0JAgWEEp6HX2QYtq6+6tpbj39u2wQWS137xNlv/ubCi227BFWiTA41adJCCSkUStCoZIBi
0qlrZ+cvvPD42Ydt8NEP023HP7f3qrVh2rIkwRgW8kOemuSt8ACUHLp4oRaJoOJ/ZnQf2e8EXDA6
PI7bd9z0p7t27p6mITRFdk37uzfPP/r0V7t2KagPIv8BoKTRTy1gokF5VCNsRc5NCm3bpUef/ufX
3zzfNW1AvXEad+3cfduJ+4ZxK0UWKMcNGMzOYjBOpuALbFNwmBF10VNWSBNaZaAp/DkdUWAvyMz9
sPGefYdvPvyp7WEMGT8Abds8+tRX3njrV03TQadgMBFw03kHlRdj5wriC6JhEqDaSPvGW7/64VNf
scHH9jCePPzH11z9gX7YTFVhqzyYi5UsY3HxCQpJQEqUe3wxCgdDK030kZeYFQpQnT78wT9bWV6Z
pjEzw9fOn3v8zMOz2co0jQa0EFZNyB6tTpppMLEgvoxH0alNs271iTMP/+r8S7NuFjqvpmlcXVm9
8+Sfq475DYa4mbs2JhadqVUpS5k4YZALrIAKmGANuNh2MQVm2ezXr1+75djBu7b7PgUWJML//eSX
NrbeDClBlMMxom0mWMPiujxp0mKNr0sbI9Ksb73xX09+SdLRAyLNVt8fO/ix6649ub29HjIHSQcV
JXbJ/sVphjNCw3/FyNXqC2CDPQvH4V7Lk+Fjp0aau0492LatamSGS7Olc68+/cwL31me7QjBAc8P
ZaSU5wI/z/aJ9EMcViBAl2c7n37x2y+/9uzSbClGM4q2be869aBIE8y3OCqz7SZ5YG0tk17YF7dp
GrEMgZRedeTzWRKLz2e2mIn9hnlz++LNhz918H2ntvpeJKac+2HrWz/44sXN15dnOxGGl01FN596
QoSm6eaS9tjq16dxIJY0JZlmDwK+EzHLVv/2vz/yxb/8zN8HDRWR7b4/9P5bjl5/15Nn/21l6YoJ
Y155TBwUn1tUqkiqTlXERnLkIT/ERmQRRhxXi63N6TCMXGqJQ1s06bg823nXqQfTzsRAaWNr/YOH
P3Xz4U/nGfQah7kcLnDF6h6NsQKpTjtX93z6zr+xuQeT9HIZCQBb25ury1cE3hg28qOnHjzz4vfH
acizKijuzFFcn+wjwzNTGeXqve+X1ABtesJKt7TpFQj9t+n0EyYiaZpmY+vtj578i/vu/tvN7W3b
y8IsS7PmcnLpIOqHySoRs8y6hi8v977du/cqdGVp6cvf+rv/euJLK8s7p2mKSIyCYkkhNftSTWSi
4KMqiFrKI1TuLzOdyLnsHxQzBNOqEGFM07iydMWpo/dOOp9S042toUotXeorV6Lzeze3h3d+Wziw
wb+XiFRx8+FPP/bMv0w6GVpdIo0CTSlz6XMWhTq1eZo/TfTlghilwmEcTUpTyKxhhIsBYkBbaZeX
dubIyyqMsNBlqQF8mg6xgX9hIeadqjdMNCl2ru5pmi5wohCpGHeeIyfnyMohVCXEh3gXZRhVDLsL
c0neTo0Jq0izufXmuV8+vmO1iSbJ8nv+4fKdjGn/gVcTZtmxImfPfX99439SfwhRJqgOkg0ZDThb
ezRqVpevYkqD1mWepxoatP1ApXst1y9feu0ny7O9V++6FgQNUfiCPwAm/zPSrxMA6BTqTDpN/gX2
h/lLlT9hkgGkP372W//6vX/QeMyS2iyfBvcfk7ywwXnhlCWXo7x39xr5AZbUfSx2xiD0N5duedPl
LyyTTopp71XXrC7vitOQzL4zm92MRDlcyVav0TYzYhrHntyZYqFLOG6yS1bEMaei5Ey8ufXmhTdf
ExGRBjrlI90MzzRRpKrGw+JS9kUNKYXynl3Xxub3IiaKTd92yjB5NFo0RRJan0cd0+lHuQ9YyB2r
VKkgoeohSYEVXOo+kp94dEQVNiKlZ+NDSsRN01FQq0z8CudVFMjOdmfiwyJNBVFb+F/khnHaisvg
LGUqhHzKF5njvpgUyiSNNBwOJDJjA/44Ct+3TWZofgGYR8UJa2kSl21cusVkrAz5C2kSE2Fb124D
L5ufLsQI5pE0UAdNJ17Anm5B8WA4pHlkMxprp9oonmkEcwheOPcnBgxxUI3NAYH56MR4ssKlHBvZ
XAzFQzmSW1EXcxYvpTChg5NOtKUSXbrAMCtj+tYsL1/hTjhk39dqjqPyJyP5vmN3qmS+BiKnsudm
ZELMpb3JTL3DVKZAHMILEMC+vmiSXFWCHC6lPicdmMDc1vvIcGmYzGyzvLTTtsLONVtz3T7Kpt2v
cnDlcXsWVz6tJEMK6iJnOnPC5TZd1OwrEAx/xGbCF7a2psYMHdBkSCoq5boBMjlSImqWlnaa8TJz
zpYZQZoTHC+QxVy2MsfgtjcXFbVjzBW9QdXhP+BkMnEElaujSU1+K0akHD06m2yZlw4ZJUqnm5Z8
YXlx1iCqZqvYH2aDOT2yztpPLJZuGrgWGsAlNlDGSp3u2D/hL02qlg9pjb6M03MuXZU6myLvcRnF
Atj5FNfi40rqq6QWm6WlHWyaYf0ckZllqKZW5krcCX8x1xQKo5sOaFLLJMxErT/upwBDOGUiTLVr
nR+vU+8GZaLjL3Ds1A0mp0UE0hzca9qhZmm2A2VSh82BFvU4zKK2dDDbfBbmMl5ZXiYGNL0jVhDm
vATkww9TbBYPT4onjVH+KekTU1m/a3xImf6S+Qu6Q2TcW5ROYAiweXw0s6XVCl/YnTSwQEbpYBJ4
/gcz/YD59kouXVjguSLxfH+Ib/OgRDlc2cGIdL5Up/4gZTUVYEsdjXTic2qK+Ghms1XmSw5U8eJe
e+ZF3TAWcZirftjSJVcMk6toaFGTmSNB8fpwMtIiGq6q7Uq2eJhakWAe1XzONKkJRZDPq25msxW4
ybN5GLbqA6Z6msd356HKIM/1LSIf98hVq9ocQptDak22gXMK1CCN5dHRHt1jxY5MSca4AqU6txgd
ftN1K/kAcXPamB89oKoxHP60IbAfOsrTVpa8cWlFt43teKeEWDnlL3GgcHhH8mUcA/ac00i2Z2ik
KUtEv0Ymz5GIlMIWOaISNbPZij2UvJo4ZMuVMwu2wMwGsrmoCdg1OTJV9X+k11DE49K4BSbHdxP9
QWmLyfFGIce+0pXDDrKFMGdr5AQHczUD2MHEaG4Qruwyp/ME06Ef3tzqCg75AYp8FDSMay/ppNwD
GWtY+TDV+VbLdBFOp9mjHE6SelpNyctVrmJJA44UaGGP9h3kCqtkBFTPprDzWYtn88zoFVwWo/BA
5DyBbeWj+Z4tP0MCn8rK2hkOMbZ1ZU2xhzoA8cXQUtsxMbwxLlO218xCawHNTVmaAzGZnV445u2H
hDjpqqPMGZuRQw2PPmDjtlB4QN2XHW+es1s2dsXJdniOC6YQP55J7iqJBngoHbRsPtgLiObHMXm+
nZO9ypQpgByg2yE2hk3vcEpZoAwfYW7A0bYHRGyyLQM2tcxwHV+2NdGXf+3y7SUMbzI2eGkBGTfE
OYdjD+Vh3xDBqIeE8kgA5yUuqPnByWXex6eOWliLMzyrdCDE/I7JE+WcgdEV4/NN+tWGIHXf0KUF
lEeFGPXwCsPPC+eTHpMc6+MtcrLIARAMYF+Gn88YpUCeMah8Gc31FizIycL88yM+XitodNkCirM6
bhaVXZSFOXkYiGFDrdkNTJRKdtVgXYVy7ikiEwFUXpkJrtUWPk+UyxnIcZ0aY/Wv/H0EZM82y+Xx
efVwnptsOMaUTw9PJ2l6M6mauDkhZsk6FtjJ6e/skoxcOFQm2KRgfYOl168kr6o97g8UUJlYNR7N
VCdwSf/lvFHukQIyeGf3v+D0F6ZSocyWqkEhM/7ogsx0rJ9rkZG6wAtV6/I7NA5cpoBg2DMc/bF9
PoVqohSyq9fU81j4P2Ix679QTmzP6QotG2Ew22Gxa5Mu9ULTQkj/LwLyQ2r2LsjGDIVN5KHDkuJg
Y+rx3+p5h1uES6Zb1of4bxb5qCEYtbpuMfXtjr4v7zK+Wvo9vmILE9fn6uZ/5SIfu0fmJMIE0LAH
jZRE7Nx52JfYlyRT5BCDTe9bLFGl5lvT4UWYYpzCzh4v8+t/AbOdyV8HcSuXAAAAAElFTkSuQmCC
B64EOF
base64 -d > $R/drawable/ic_large_ai.png <<'B64EOF'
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
nuyYmrYAAAAASUVORK5CYII=
B64EOF
base64 -d > $R/drawable/ic_large_system.png <<'B64EOF'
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
jv4flcR07YRY1RYAAAAASUVORK5CYII=
B64EOF
base64 -d > $R/drawable/ic_large_alert.png <<'B64EOF'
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
6P8B1Dvwm/P/YH0AAAAASUVORK5CYII=
B64EOF
base64 -d > $R/drawable/ic_large_reminder.png <<'B64EOF'
iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAIAAABt+uBvAAAhc0lEQVR42p19abBlV3Xet/Y+507v
9aBuWi0h6EatwWiebIsZYpEEhIkDKRNMcKWCGX6Qqkx2pVxOKnG5bKhUnFTyJ8S4sB0HCLgyoGAT
jBEYA0IICSGpNYFaIxoQUot+/d4dzjn7y489rX3ueQ3JU9fTfe+ee+4966z1rW+NTzY2DgAAIAIj
gEAAEfUPYgQCIPwICEw8DOlgACICQiQ/hXBCqINB/0T4DQAQIiDylwAkIOFYMhxG/3L/E8NDEiAI
kgIw/J4A4AgK6MLLnX8Vw2tJkCSEIB0I+O8AnAvvUiXpSLoSk2QkAooE0QAwSSLIv9QHiBcP1NmU
pPLBWQwQAb24UX75dyQoQaxEOBgMUlbiSsIX6EPSWxA0EFe+jQAu3pl059IbMQrISycphQAiUjyI
0hEptAaA8fpS6Ai9kKTUmnAco+KsqdiQfPJLHGAQdIrpaQKAAZxAon55PXb+/I4QuPL6YSAuKpE/
IYUCggQc8juSqATFZUP/Q35slAiMFE+iL7UhEzNZPVFa3Nr909ce1AEC66UQj2G0yvASf0kMN8PL
y7/Q+fdy6orUezCpoTZ8F84PoBITPqfJuJPuPyUpiDaZBEBJ0ZREpGeGg4bmn2I6QIpjAJCSrsCQ
EAgN8+eWaEFevgZRxRAkIs4/liA7IQgxAWUYldZEGQUoRFS3eIsqAEaYdEdEIAz/L69ftB4JogSS
sBRCqUtVkgoQkWxH8kFMqOwfiInALAw4nG61eNkyIZCJ+iHqAQxcUCKCASio9bN0EenNhNQ2X5mg
CBTAqGtPsC3xyk1CqHiMiR4Nks3N9HxWVisGR4cMQ6IgRxTYEjBGOaysV+KhI8lLogpoMQUb9Kbt
hIARr5TUckmPvS57AQu8ZP3rpIrOW5QSKTtCuH4DjU1BglkcGd1L0WQTEwiFSvHYFxOT4KL/hgnX
GQA4wj1B8f9Fj6WlA4HrAZsoo9Jf8Vlx0b4CTyFdQKZKAO/LvTkZfeWilEKSBknBCZSD03oUtUYK
E4uH9R0/lJtTSlR4cdEOLoia8OZDoo/fIuIcA0hloJII6R5soi+QpDjh7C5eYGW8eJU7175JklyU
ohnlmCTypp4eIXGonr9XtIsKrSkRtgGarF+JWDJeZtSmYBDJbATMukNAaKSUbwagpMDUNDVBdZCn
wEEqCI2R4goVIYJmRsjWB02aEkhDRKi0RmQNjKC8m0ZriQwlIIJRhA2ZTyaUNQxuSxmTkBAhoPBY
gUu++Q5gvBvKEyQljfRdBKhQhgvZBMJ3EaEMxB9roUmhPrv4+9Iw+2xISmuKPEB/dInoSyloTdId
odCQrpQL1gh01COvucYFfogIJgzxiVQmYEVWB+28RQLR988miRSgI9nTJWbUE82wHilaNEimQyzm
6T/7wKQfeIooiV56XyflQUoEifAIKZGCphBPu5AqsUGg8F+RH0svfNX8RwWx0jMccwY9wlq0cYav
yPrTyzUzTD4reypmsoTEaErWU8R6EBfUKCC4PjMdKkR4LszHFOCiIcloJAo8SPpHCs6kR9l/iXbu
6UMX1yUExIJUiFvw5qQ7A9qlgIblraDS0PRqRRcS7aiKqKrkOoCSHSEGBVdSwXuO9aWI5Nb1SJ1Y
Bxg67sqxu8nELtlZBCBCmKMzAK5gPSEsd5Ts1FnCnA+4Yn7GRVzyMUp6UEHW7rnJcXwWmRkA6Syd
yBiNlkuK+DMPoiC/BAolwnsxfriYbUgMIPDw6NyMsODN/nrS81H6BiDF5VMr/fLZDwgiXiXPFqiV
BB6Eno+PUMtCg0THGUjEsufOUuRRMmwvmhLCNSSpD52I/wADihhsAgNiEYiLBhidG6CwSKlEGM7G
7iMXcQy3J8SBYNCg4pZGn6u0o5SL4jgJy8uoTcqkmqQAY4gNBVOSTNwCvZGCGSZBKEsSklBpJvoj
RejInMoQQeHLgnyjnAoEl36sVhU+XimLzvv0DyiZAcoozGTlCVmgH8uJdMotRw2lJ08moL22i3fe
JegmEnCRKmGQfhXOxj52E4N4VRURhuSYsZ9ILuN4zapNoSkpvS1luhqDYUf2aMpFZSlIvqssgwzG
VKxPZgTiXTj1kDJxUe9y7MUyPI7aGhONBW2qslnlHCvRy7SqtK8oAF4LR7yJiYnkG+tJj1JfkvcS
Ez65IVP6sQAVle4JPgsQFyHcRTXzOEJvQjlST+8jWUoRtQTMDj7dhWhi/qgSWaTv+0N0KkWMlo4x
OhUvRgitPjF1rd4l61E0N0Z84RrlFc/kFIjDAeI9TZJJhGsRcULj1DULXChshARJDEg8M8iP1SdK
UaBUkgibosiZNOt8M7KTXs9k+8ytiVK2BiLoHKygsqBjP0bLkhKSYqSfsie9EGhS7BD4rk/8WaAR
uA7GgoDrggRE+SGhzs9KAn3DlOenlNUkyV4OAE0w814evv8gwoiJl2eKVHRKLfrfVwZNy+UKmxOx
gvkyaJnRFZTwXURgjP9eegkjRmCMGB8SCmyKBA0qwc4S1mBjKsslmwbWKrxP5zFriQdk1xEDA9E6
gTJsqiIb1mnpdT0i1liylNXEeH9QW+wsef459j03jq+6oHrutPvkF5Z/+Z12OhaQOeddpqV1zSN4
n6z2UiSehQLZWfGG6+pfeuPorE1z10Ptx/5s+cjT3XQsbZeTISmxUbi4nClgroiUHk2podh9mzMR
iTeTJsKzuskQkeL3Xn38Hc4HQASVxXzJo4fNv/uHG1ddVk8tDh20r7uyuvO73VPPu1EtIfMtEKPe
wsAAxsAYmJKaIjqKQHGNGMi84ZXH7O+8f3booJ3WuOCC6hUX17fe2zx3iqPal8JkML+qqaJm3fpZ
qpyarlcNKs6AThV5Uim0ujJYNjz3gPnQ+zfOPdsuTrFzmG/TjM31l1ZNg5BbMfCSNQZVBeMrWUTT
YbHiYoW2g3PwmfbKwprwRkbECIzFqsErLqvMRObb7BwWP+J555gPfWDjnLPMsoE1yLlelUSW3qXt
ftXST0sUAD5U3hzCJhPdYdKs1mFzYn77vbPzX2qXc1Y2Y/nWDhPEGIE1MIKmxdYOmw7jEfZtytHD
5tqLqmsvskcPm32bMhmh6bC1w6aFNahsMEABjOGp7Zx1qCyWc57/Uvtb75ttTOAcjEEq0vQ+f69m
vvZUcfEioTavKkO9gD7GVrsKO5IjI5gv+avvmFxycbXcorUA0DlMpvL4Y92Xvt1sTOFc8G6LFUT4
snPs5efbK8+vzn+x2TuTupLaAkDTYdVya5sPP+Xueri95+HukacdyUktTkBic2puvqO58fr6pefa
5YLWwBost3nZxdUHf2HyOx+fb0zESYE1KOq4RRU3UUcqNp+iZbtvz8zEjFcPAkx2NDmrv45NENgK
Owu+6WfrD7xt2szpb6AjxiN57kfuX//R/MkfumktYrBq0HS4/Kh5389P/sGNk1deWR95sd07kVEl
xoSPaC0mtezdkCMvsT9zSX3D1fWxc80PT+Gp55xzMqpgDU7t8J6Hu1ddXu2ZmbYLDqtb4dJj1WPP
dPc91k1q8Z0bPc5ZYo2oH6X/LEGI3b93I0FsTzqpEp3sX+O0CeVGsRZdhwN7zW+9Z2NzKs75Kh2s
xek5/9XHdu57tNs7FQjmS778iH3/z0/ec+PkZS+phGhX6Bo45twxYhrMOXQNuhZVhZe9tLrh6vrI
YfvsSffU866qZFTLk8+5+x/pXn1lPa5BF9TDGrnkiP3i7e1ihcStcpfMADAnGcmQBGH375n2/JfS
HYjpS0dKCiMi1mJ7zl+5cfzqa+vVnDYqgqnwbz4+v+V4d2CPdMR8hbe/dvRr75pd8FLrOrRNQbV9
PcsxNPtErAnPtiuI4NhR+3PX1NsL3n3CVRaziZx4yj37Qvf6a2rXBTRoW+w/YNolv3ZPOx1J7iGS
NW8VaiDUbUeljIQQu3/PzIiICTywFMSA4CQbF2GkMlg1vOA882vvnFaJqDuMZvK/vrz61M2rs/ZK
28E5fuCt019+81gcmlX0LLFPqbKoRmJHUk2kGoutxFoxgHOpCggAzQqVxfWX17Mx7niwJWVjIvc9
5vbP5LKLq66JmNjhwvPsLcebH55iZYWUrEF9W5PiRy2p0Iol9qw9s0RzTF8QnumUabPAWaL6GCxW
eM+bJ9deXjdLGIEjqpE8+XT34U/M/WFNx3/2jumNrxutFgBDPsTnkuuJWIOTW3zg0fb4ie4bd7V3
f7f7wXPu1Gk3HsnmhtiRuC6IyVtu1+GKn6oO7zVfu6cxRqyR4490r7ms2r/HdB2MoHOY7TPLBb56
dzse+SyYMh9KaVzSU5zUzObDE7t/70zW8/ZRR/JTBus4ZUU64sAe+Ud/ZzobZWdYjeT3blrc9VC3
OZWtHf7KW8ZvfcN4tc1kMs5hNIYAt9zTfurm5Z98efW5W5vvfr/bN5P5kl/4VvPntzXfuLe9/1En
xJGzja2lbfP7titcdKyqgG/c125M5OSWWzV41VW1a2N5ijh7n/zFHc1imUhm+i66m28NqsvvHBJQ
FIQkDFpzXsF/2Qqn53zz9aM3vXrkDccRo5Hcf6L9yE3L6UROz3njK+r3/a3JahETaV46M3no8e4/
/PfFTV9bPfGsm6940Uvsv/z7s7/2s6PrL69fdUn94BPu+z/snnjW3XK8ve+R7shh86IXWY9E3hO3
Da66qHr2eR5/tNucmoeectddaA8ftG1Uon37zaNPubtOdJOx+KbEXTQlZzyGrE8M+sXLRITYC750
edPfCecwm+CGa2sw91nC4PO3reYrNi0uPWo/+LZp1+WTO2I0ka99u/nNP5rf/XA3G8vmVCorb3/t
6NAhszjNxWkeOtu8/bV1ZWTPVGYTuevh7jf/cP71O5vRJJbeAQG6Dh98++TlR2zTYr7k529rYCOC
EADeeG09Hed2zOLz99Lh/Zpu/jKDteCy4l+4QVHc0xHTkZx70LiGwbVXeP55d8vxdjqWzvFdN4wm
s2AdSTqf+crydz81b1psToVA5zAdy+GzDJeB8nHJw2eZ6RitA4jNqSxb/NtPzW/6q9VoLC72Y7Qt
phvyrhtGHTkZyzfubV543tkKJIzANTz3oJmNpGPR6ziQiFNdYUpITC1oAy9YC7P70Yc/mzXYmvPB
JzqzId5D2w354h3tD15g2/K6i6qfuWzUzOmDIzqMJvKVO1Z/+H+Wk5FUNpAXEZjQf1P0fphg5HAO
lcWkxh98bvlXd6xGE/FKYQ2aOa+/bHTtRVXX8pmT/Is7GrsRDMpsyINPdKfnrAxUR9xAjV6GYquk
DQbDGsMBUUtfwQBYwUc/u7z3/rauUI9w+53tf7t5OR5BBG977dhWwSicQzWWhx7rPvKZxaiGMXBO
5U+MyNCN8IUdz/qNkVElH/nfyxOPd/U4yMgRtsbffs1IBOMan7x5efudbT2SqsLx+9qPfnbpgY8F
udm13l08Ez9QJevB6O5Nubon1VO7upYnnnX/+D9uX37MWiP3nGg7ioice1AuP9+6VVAfb8mf/tLy
9Bx7N6QIAc74Jer96gqntvnpLy3/+btn/oTWwK14xfn2nAPmmZPc2uG/+P3ty49Vbce7T3TLBnUl
LlRXy25WYrd8SO9Jg7Vc//onlH5OhTqzMqqkc7jt/u7We1sC4xqLJa+6wM42pI33uZrgW/c237y/
3ZiKc3092U02Rdc54Bw3pvLN+9tv399UkwBGrcPGprnymJ0vOa6FwK33Nt96oHPEqAKJH3Pn+8+x
97NBrzmEA2LlrtAWOTswG8tsAkCcQ13h6osqmFSGAhy+fGfTtjAy+LF26+xY6ygUrBrc/O3Gd1sG
h2Vw9UVVVaFzAGQ2kdlY8gCD7KKTZxKTEhDP9Er2MkQiu57UOXrV6BxnYzl6tkUbmuCsxanTfODx
blxL5zIliDHY7uJhLz4Q5zCu8cDjbuu0szYk1dDyZYftbCzO0eOdY5k+3PXmDgf6+lgjOJN6EEM0
dPcD/OepLPZuROpFmEoefso9v8XAFeOVh2EAaIH1bwbjrEp4FWCtPH/KPfK0M1bSW+zdQGWHz9OL
2okfJy4OahAH7id77bPcTWv7mYqNKWZjQzUbcXKLPmtDDrycwUyLk2wv6BjK9CxBtO1wcou5hE/M
JmYWKBKT0rDsuIs/S3o4oFoxvZY+kJF1r87iNX0gYAhze4cljOg6nLVpqgp0uY9pe+HaLrdq+H+O
oPPfRQuo63Bgr7zuqqpz2F6GGQk95NR0OL1wMNEjOdQWZ+2RrisCq34yKLnen0h3QhBrhgGY661r
vQNCBq53r5LV9KFO4jAN/ZeyL+ebnbNlOWJjIh/4hclv/PL0qguq7QUXKxqd6+ql//otqiiUiH21
7Ssx145X56nANSgOKhZbLQQ92kLVbar11//SGrxwmm2LagznwpXsmYm1YeJCm5O/EU2LVQNCHGl9
Ndmh63DZserSI/brx9v/8ZXl977vJiMh4ciqwt6ZSYlkY9A29BhHBe1kj5AoNqyPwZlokRmQzRAz
GDoRe5gdB7Bwes7FyuXhwo4H9kpl4Vzo8CeDsjsHEcyX/PrxRkaog6sOqrRasnV49dX1b79/462v
qhercNOswYG9sXmTEMF8he0Fc2fC7tTE3x6qCH4YjCIpNlrMxDogFy65/K2k41jkfaVtsTVnag5x
HY4eNi/aJ00XZBNlRJLOYVTLZ29pPvY/F6d2OJ6JSAjBfWPJcs7a4r1vnV5zkZ0vXOdwaJ8cPWxc
m+eLTm07X1MtTb7wrbtpDfswnX/pOyDi/KfmHRwGL/Z0Kr0keW7AGGwv+PDTRBXJboeNDXPJkWqx
Ct1/4Z8DKZ3vxDC46eurX//PO5/76rLtMJp6a4pBaQNWuPrCqu1kucIlR+1sw3iJOAKVPPqM217Q
+Bq5ohH5QU9N+q5sDbOi9zaDfsq39YNqrq1kAlRS1b/0ifBlwzsebDNrIiB4w9X1KFqQGqslQUc6
x9lYnv0R/9Nnlr/x+zu3fKepa4zGQqKLmemTW+yIUY3XX1UXyR2H2x/oVo3PyXKomkwOKpR6sIZZ
4ePbfXsGUq4oe/Fyp3kxmlt206h+PSOyveCbr6tHtZ/dgGvx4sP2e493Dz3ZeaxVehxe5ZxYw1Et
Pzjpvnp3+90n3KF9cs4hU42lnsrTT3X/5c+Xz53ia66o3/HXJ92SvtBqLXbm+OifLuZePV2hOy4D
XqlQvh+t8FyyLtbgxeLcRp7505xxvZk/9geWsyTqiarC48+6O090r7yy9vkgR1jgl24Yf/t7XdMG
1ks1MuCZVUsAHNWAyK33tXd+r33lpdVlx6q24Z/d2jz2A+7flL/7cyNfy/ep1Wosd93bfP/Zrq7F
udxnt2ua+YxBBrW5EKTYfXs28iDXepeQFAOIu3Q0iG5kAGCMrBq8sMUbrqtTG5FrcfYhe/Ze+fJ3
WmuhZ5XW9Z/AqAIdHnyi+8bx7lsPtFtzkPynvzi97tK6XYSoxQicw7//9PzJ51jZIB2HpCkEM+RB
4UBPp0rNCl21oXC4b8809OzEnoZCBDl9KzKUpRBoQYbXEhhXePSZ7tg59sLzq1QIa1tceLSa1Lj1
vtZXHKk6dopr8CUzYlSb6RgCWbV8/1smN75mvIrS6RxGM/nibc0nv7iaTaRLF+kCLWOBmN7cFEEd
xKa1KqvduznLTdG9zrvigfQ6F1AkSaXH8EVAyiPPuDdeU0/G4mJ2tW1x5cXVeQfN7Q+0p3Y4qsWo
MKLnb32Z5NQ2Z2P5J784fYuXTuznrWpsbfHDn5j71pFipUIcsgwYR1GUOq1sKOBcMRXRmG33bs6S
eGTXlhcZaiLJDYtp5FW3N49qPP08f3CSr7+mzgnWqEfXX1Jt7fDEk918GfuvTO4koUPrsD0nKW+4
uv7Vd06veXmdpeMJtJUP/df57Q90s1FI7+dLdZEURnn1MgdctyyVMNBe3+7dnKlxwr7usIc1a7pT
mp7o8TwS4xHue7SzIj99Rd2uMq9rGxzcb153dXXxedYBWzvcXmDZ8PQCyxVcB0AObMr1l1bvfcv4
nW+c7N80qyV1ZW28IR+7afEnf7ncnMW8pb8gFy7TaTJSXnPPlnv/yiK1yHmHDxpfIAy7BQZr0LGX
Iz6bxlVM0UhevFZi133T4tf/3uRNrx2vtpkS//5D1BMB+fwLfOj73cnTPLnljGD/ptm/KReeZ8/a
LxBpFoR6FYHRhnzuK8sPf2Lhk6q+sMM4NUjAkT5PgBjQ5OYIHx6TLqrP0AP6wxwh5x0+qK4fQ60K
YoSxH1pMObRg+iNAkufsff+VAYjO8b1vmbz7b066jm0buuS8LvjORqklF1kcQLBh2wWSHdIgDlUF
a+Xjn1989E+X1ijojX0QwXfFC3ZpB0z6pYvHuLwMxp/EkY6CKLtQyNqzMZM4eCaKn8r6khG9SEL6
Y5X6GL00IkwmGPn6Pe0PX3A//fJ6uiFdk9s2fOTVtWgbdCt0vmOoK/o6/MWPZrJY4Hc/Of/jL6zG
o+z4HNIDehNzVJaVuLvLFkT0A5Ho4yRzaw/SezZmBTuWPOmuXb7q85Wi3CG77WxRzxIiGI3k7hPd
bfe1eyZy4YutHYvrigYXo/uSJEOpbwIxxM23NR/++Pxrx9vNqUmdRC5eidMBBEoRZPoX4cUpNphR
SSKOBW5NQM49dDA0caPf0bHejpewxqRRe7M2TC5Dk+QIvZvzBnS4/hL77r8xueKYrScCgE3cb6TG
/I0BagHQLHnXQ+0ff375zfs7KxyPxLm1lDbj3AqVBgXDydTRY1Piii5uVHJpW46DS77PY9A5hw7G
1uc4hCIKa3KHfAIpvV0oNw1FiVDLKAwRqDk638S5PedkJD91xF5xzF51gX35kWpjIsagsiH67xx3
Frj/se47D7V3PdQ98Hi3WnE6FUTETWAMiFPExsvC9ddMxaUvHl+SKBMMhQd9/CIh57zoYGyLEmOY
hpmk6APK0xhi6BcIDIhJ+gP0sa++IEoCGAsSyxVXLaZj2TOVPTP/HQS2dnB67rZ2sLXD+YqjSsYj
CHIuzQtCYtYt3XBtWS5JJ6lMxG+N2flHwDmlO8HZoVJTfVQTxHmrWBpCCoMBTG1Hu49bq1yUj2EY
m/5DuqYDgPFIfHvK6TlP7TDVs4yI77etLPbOQjAV8iQ+GexT9YEis18+0tIJyVXR3i0RQqerUHGs
WlcHCFR5BlstjwnrfOLcNsokMkXTKUltQTnojBGZHz9y/WSA+EGerkMXFbA2oA3btaiKP3TQpRzf
9dXFrQmMtytl17QexcdCkvTfo+NPEO7CyiCfFMmBbpRvlXBb1NinVpGi74FrpRGuzbqVOwEovfl+
0Qtb4tRpudAmPaDqzYghkpeUS3l37arieVKxhEnFIvSih0qx0SWdrYzXYGezqXbrkGKysEeKZNdh
BVlvAemZHteqVDEglIGsOLUm9zI10suZp54Np6E68R0nOXGuyGGZ/QgEij3TIyrGXTkknITbFCZh
pJ99YppnU21nFDWqr7r2GOtFKStWwhOUSoRJqX51XFQTc77/hFqNmK4HsZOEAELYIZE2K+9W3ic6
UsdrZbGbgJ1OpnEXUjHp0W+AKddp7brNb23CuJ8JxlDZlmt6F8c0c3I29ckrwud6ehRERYfMIdMk
tMswn0SQbLSIdaPNEpCKyFPGxbq+YmtjGDHrbQYJCyQEfsiRao1GHkkemPQvHYJa9Tfch6TbQRQD
1lnteGmSSr2uTNY7lwVKKm6JvAqnAKnINiv0Zq3T1GxCkzAGQabhB3WtQQQUJ/Qm4uKGo7j9otyR
GFPRultNf7jhcjnL+rpAp/09J4r5n1jORaSU0e6o95TG8qFC6yKX5MGRhJ2MZ/mOSrFITGfGRPrx
KIsJIyncXFx5wLUCLGWtK0t+jHQECjtYFG1clFaYaV5zAnl/K3TPDUugES07p02MqLylOVDCbEeI
63tWF2fw47R5lJFjoMvJxap1e9QL7vScOsoNf+CZWnbYA6+YV/c0qIuf2D+gMpBkDmXsGqXj0ogR
wSJjG5bleJAej6dqT42coXswr6+BcKiAonRHT9fo2YicS193+bu1byVC6vleLvDFt3FreMTSZyG7
tqw7LrWjMEW5wZ96fQxln/FoWi4ckTP17bHfEpxMss/vONyXRtVsqjpWJAYEyU2ldTaS8SLuBmAo
y6xB8noGo0h3MLxKYZOmP3SppCwMYoqxWKiWyBCdlV16ZBlXyeZlLHFDBHvNRcXqlkQHUq1R+ruP
kqAlcWjGRXcuTioBHMAavW1ax2KpbdE/oLigKjqwkKLfgDEWS9iZFjPGRF75sYcbYHNOzam1n72l
qYnESLo6icYmAy0WJRsioTPwRNl60qPUPT1yImC+4KhzhEqbQIO3x6b4bBaQRNgbWvmlfiEFtRPl
7LmmO1zbg1xUt9mbKB4AIafLigmMXOEK2ZOO0iMXVcZR92XkBUqRYTOoT9kK4gg78hg0MBgtQ4y5
6CfT2Bv2se1S9mbZQNdrFew17lFf81onb48NaX1RDFjrixTZ6CITghjo9zNKSaZBQMVt7MlorZC4
3lpNKRofB3qOqRjQ4DBRWcYr2lAi7XZca+0qSrLKx7kwBaPCDxCldHQoG91ZL5+dd9pHRqM7OaRY
elnmevKNltAK6h2LFEu08nL4PgNCoYMoV70Nc4hejxIHunaD7TAs8U+n6iIhcsg1EtUYI2SRddNG
GjVot0CURb2H63sIZaAVUDeh9rq7tK2RA826ZF/DqG++lK7K+zjmURPdGaXLPm6wuLquUOx/hjUB
Ab01Z+oPN/T/eEFvZ0E/k1PwIFLyWqD0Kg718mDwKSpaFDfYK1nHUI9lzkzBllMZjahi4lC2/bOv
vxUG+sTjXyGIeUIOLalOi2W6vkh1ZBFsLIUxys1FQrTLFha9lisyBF/AEAlWQ6ZFgcGRh5HmTmsf
teMLudfowqhj2nXp7KJBmhWu7VliMbUKt7ZJdrDFXWsTy9zGYKSazuwyG5IUCkSwkP7gAfNSX8d+
sKJ9PGNDjFsj372vatc4aJ0SEZ3EzjClO+ti6m2bZ588gX7nN1KiWc7QHwfmoYbcBS8pdOjzgDT4
2zHmcDIboFMha0rTnmFCYViDUHbMro8wxHh9l1SyhqEeA1KB5RkmQjCkXykNq6vMmjf28u1IcUns
V/Ny1YEbz8Diz6xBGpLSXmdPRkzQHeq/KDDAm1Obpk5LrxfTBv4ITb/pn4p1dDr3qghL8lwqV+tj
/WyJVNs3uQvo/L8JCPpPMKRpHMk1onjpsraSZyB8oy4H6Dhjt3vIsmjAgsKxB3D9RHUI+VyOvrIj
cxwcr/z/ElCf7EuuseQ5l+BPROKfcxD912XKrC6knwEhdof63mHr8Ud/UCe6thhJ9EKZ1Fj1E35V
P/mhjGZikEPTxH1l6C9W9P5cz3qiEusFRw7FIVJm6VEmpzVUp27Z8k9puV70+xN//V+oFX6l0j3s
8gAAAABJRU5ErkJggg==
B64EOF
base64 -d > $R/drawable/ic_large_security.png <<'B64EOF'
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
m4NqGSuNb2C+gjeb8TRF9+rpl7qze3btv7sZ1rHapKJaOvzI9o2La+8cM0XlRuXDfDSJyNWTz29e
PT+xa081vVB0Q2+jLABoY/XMiW9+8dyffdUP8LvwdAsUhOvttT33/+S9n/qnZEoO3IetrSa75178
38f++N+VnQkHiwmwROcuGbXFuPIVcNfyQWxpz6rPpfocoRGWd8dCABoQRioe+jv/cvHgkXqzjybK
iYRkznzny6ef/RIAmqoHwrqXb4fbRXdq7rZ7p1cOlb1pAKi319cvHL9x/mjT3zDVhICg72c5gW0L
AO549Of2f/hnXJParxm2tpzsXj31you//UvADSAJW9/VcIvpo/bc7inGfkbomqmDcX75YKb+BDU6
bxmOtHeywxCQCA3bupqef/Bnf2PXrYejbObHkDrVpde/e/JbX9y8crboTKEpAsNGJCNsuR64ThEA
iFjEwlQd91JaxM1N09+c3L3v4OOfWb7nQ81gGBZBg7Ate93rb73+8u/+ynDzOpmSuYl28V3DpJnB
D5PuvZlExHQn58eAtBoY14tVUa+61ct33Co0UzTb66vHnpvbd2RyYcXWdVQdbd1Mr+xfvucxNGbt
4smmv0ZESAbdLCIAFZUpu2RKKsqi7JIpHFoG76ib/gaV3dsf/uvv+8v/ZGbvnU1/EBere+ucff3l
3/2VweY1U3SEWWWuLIG1JbQYXy0eELiE6U3uahsCULd+QS2nBz0yrZ8KOEdlVW+vrx5/bu72I5O7
V+ywjgDPTWOq7u6DD83ve0jYDjauDTdv2HoQUE20GOZvaTO0wy1bD6vJXUv3PHr3k5+75f1PIBa2
1m0fW070rp157eUv//Jw87opO8JNAF939awSObfJcKS+8T9NjQFw19KdTnKOy3janWgk1eqhtiar
lz87Fd61xibn7//pX9591wea/lAkrXkSkaLqAMH29dWrp164fu4H6xdPDtavsK3FWuYaAF3jkIqy
O704vXJo7rb7Fg58sLdrERia4SCOkYgwIhbdavXYC6/+/ufrzRtUdsQ2vhRJiMP+ykPHPevWQ1Sg
Y6yx7u7j3O47ERGJxqjRGmi8VEohAKm1biWDeWPENoB08LGf3//jPwsgo61nMqWpiBto+pubV8/1
3121w83h9joiFN3pojPZm12aWLit6EyQAVsz27rVeqayAwCnn/3Sqaf/q4glUwo3EohC4DsBg9qj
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
tY9GAAAAAElFTkSuQmCC
B64EOF

cat > $J/MainActivity.java <<'EOF'
package com.coldlogic.planner;

import android.content.Intent;
import android.os.Bundle;
import com.getcapacitor.BridgeActivity;

public class MainActivity extends BridgeActivity {
    @Override
    public void onCreate(Bundle savedInstanceState) {
        registerPlugin(ColdWidgetPlugin.class);
        super.onCreate(savedInstanceState);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
    }
}
EOF

cat > $J/ColdWidgetPlugin.java <<'EOF'
package com.coldlogic.planner;

import android.content.Context;
import android.content.Intent;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

@CapacitorPlugin(name = "ColdWidget")
public class ColdWidgetPlugin extends Plugin {
    @PluginMethod
    public void update(PluginCall call) {
        String json = call.getString("json", "");
        Context c = getContext();
        c.getSharedPreferences("cold_widget", Context.MODE_PRIVATE).edit().putString("state", json).apply();
        ColdWidgets.refreshAll(c);
        call.resolve();
    }

    @PluginMethod
    public void launchTarget(PluginCall call) {
        JSObject o = new JSObject();
        Intent i = getActivity() == null ? null : getActivity().getIntent();
        if (i != null) {
            String go = i.getStringExtra("cl_go");
            if (go != null) {
                o.put("go", go);
                i.removeExtra("cl_go");
            }
        }
        call.resolve(o);
    }
}
EOF

cat > $J/WidgetViz.java <<'EOF'
package com.coldlogic.planner;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;

/* Home-screen snapshots of the app's visualizers. Android widgets cannot animate, so each update paints one frame;
   the picture follows today's progress (rays grow, the terrain ridge moves) and drifts a little with the clock. */
public class WidgetViz {
    static int hsl(float h, float s, float l, int a) {
        float c = (1f - Math.abs(2f * l - 1f)) * s;
        float hp = (h % 360f + 360f) % 360f / 60f;
        float x = c * (1f - Math.abs(hp % 2f - 1f));
        float r = 0, g = 0, b = 0;
        if (hp < 1) { r = c; g = x; } else if (hp < 2) { r = x; g = c; } else if (hp < 3) { g = c; b = x; }
        else if (hp < 4) { g = x; b = c; } else if (hp < 5) { r = x; b = c; } else { r = c; b = x; }
        float m = l - c / 2f;
        return Color.argb(a, Math.round((r + m) * 255), Math.round((g + m) * 255), Math.round((b + m) * 255));
    }

    static float hueAt(float x) {
        float u = (x + 1f) / 2f;
        float h = u < .5f ? 288f - u * 34f : 271f - (u - .5f) * 2f * 52f;
        if (u > .82f) h -= (u - .82f) / .18f * 22f;
        return h;
    }

    static float rnd(long[] sd) {
        sd[0] = (sd[0] * 16807L) % 2147483647L;
        return (sd[0] - 1) / 2147483646f;
    }

    static Bitmap draw(String style, int w, int h, int pct) {
        Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        if (style == null || style.equals("off")) return b;
        Canvas cv = new Canvas(b);
        float k = .6f + .4f * Math.min(100, Math.max(0, pct)) / 100f;
        float drift = (float) ((System.currentTimeMillis() / 60000L) % 360L);
        if (style.equals("terrain")) terrain(cv, w, h, pct, drift);
        else if (style.equals("ring")) ring(cv, w, h, k, drift);
        else if (style.equals("orb")) orb(cv, w, h, k, drift);
        else rays(cv, w, h, k, style.equals("orbital"));
        return b;
    }

    static float formation(int w, int h) {
        return Math.min(w, Math.max(h, w * .5f));
    }

    /* Icy aura / Orbital aura */
    static void rays(Canvas cv, int w, int h, float k, boolean orbital) {
        float S = formation(w, h), cx = w / 2f, cy = h / 2f, u = S / 1000f;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setShader(new RadialGradient(cx, cy, S * .34f, 0xFF22164E, 0x00080618, Shader.TileMode.CLAMP));
        p.setAlpha(150);
        cv.drawCircle(cx, cy, S * .34f, p);
        p.setShader(null);
        if (!orbital) {
            float[][] sm = {{-.28f, .02f, 0}, {-.24f, .22f, 0}, {-.2f, -.24f, 0}, {.28f, -.02f, 1}, {.24f, .22f, 1}, {.2f, -.24f, 1}};
            for (float[] q : sm) {
                float x = cx + q[0] * S, y = cy + q[1] * S, r = S * .27f;
                int col = q[2] == 0 ? hsl(275f, .8f, .42f, 90) : hsl(218f, .85f, .45f, 90);
                p.setShader(new RadialGradient(x, y, r, col, col & 0x00FFFFFF, Shader.TileMode.CLAMP));
                cv.drawCircle(x, y, r, p);
            }
            p.setShader(null);
        }
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(u * 1.2f);
        p.setColor(hsl(262f, .9f, .75f, 80));
        cv.drawCircle(cx, cy, S * .305f, p);
        p.setStrokeWidth(u * .9f);
        p.setColor(hsl(262f, .9f, .75f, 45));
        cv.drawCircle(cx, cy, S * .345f, p);
        cv.drawCircle(cx, cy, S * .4f, p);
        long[] sd = {7};
        int n = orbital ? 340 : 300;
        Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
        for (int i = 0; i < n; i++) {
            float r1 = rnd(sd), r2 = rnd(sd);
            double th = i * 2 * Math.PI / n;
            float cs = (float) Math.cos(th), sn = (float) Math.sin(th);
            float clus = .5f + .5f * (float) (Math.sin(th * 5.3 + 1.1) * Math.sin(th * 2.1 + .4));
            float nn = (float) Math.pow(.5f * r1 + .5f * clus, 1.7);
            float len = (.02f + .17f * nn) * (r2 > .93f ? 1.5f : 1f) * k * (orbital ? 1.12f : 1f);
            float a = (.3f + (r2 - .5f) * .07f) * S, e = a + len * S, m = a + len * S * .6f;
            float hh = hueAt(cs), l = .62f + (cs + 1f) / 2f * .22f;
            p.setStrokeWidth(u * (r1 < .6f ? .9f : r1 < .92f ? 1.3f : 2f));
            p.setColor(hsl(hh, 1f, l, 235));
            cv.drawLine(cx + cs * a, cy + sn * a, cx + cs * m, cy + sn * m, p);
            p.setColor(hsl(hh, 1f, l, 120));
            cv.drawLine(cx + cs * m, cy + sn * m, cx + cs * e, cy + sn * e, p);
            if (r2 < .62f) {
                dot.setColor(hsl(hh, 1f, Math.min(.95f, l + .14f), 220));
                cv.drawCircle(cx + cs * e, cy + sn * e, u * (1.2f + r1 * 1.6f), dot);
            }
        }
        cv.save();
        cv.rotate(orbital ? 9f : 6f, cx, cy);
        p.setShader(new LinearGradient(cx - S * .47f, 0, cx + S * .47f, 0,
            new int[]{hsl(294f, 1f, .68f, 255), hsl(262f, 1f, .76f, 255), hsl(232f, 1f, .82f, 255), hsl(208f, 1f, .84f, 255)},
            new float[]{0f, .45f, .55f, 1f}, Shader.TileMode.CLAMP));
        RectF o = new RectF(cx - S * .47f, cy - S * .085f, cx + S * .47f, cy + S * .085f);
        p.setStrokeWidth(u * 7f);
        p.setAlpha(26);
        cv.drawOval(o, p);
        p.setStrokeWidth(u * 2.4f);
        p.setAlpha(210);
        cv.drawOval(o, p);
        p.setShader(null);
        cv.restore();
        p.setStyle(Paint.Style.FILL);
        p.setShader(new RadialGradient(cx, cy, S * .1f, 0xFFFFFFFF, 0x00B49BFF, Shader.TileMode.CLAMP));
        cv.drawCircle(cx, cy, S * .1f, p);
        p.setShader(null);
        p.setColor(0x66FFFFFF);
        cv.drawRect(cx - S * .2f, cy - u * .5f, cx + S * .2f, cy + u * .5f, p);
    }

    /* Spike orb: rainbow 3D sphere */
    static void orb(Canvas cv, int w, int h, float k, float drift) {
        float S = formation(w, h), cx = w / 2f, cy = h / 2f, u = S / 1000f, R = S * .2f;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStrokeCap(Paint.Cap.ROUND);
        double yaw = Math.toRadians(30 + drift * 2), pit = -.35;
        float cy2 = (float) Math.cos(yaw), sy = (float) Math.sin(yaw), cp = (float) Math.cos(pit), sp = (float) Math.sin(pit);
        int n = 520;
        p.setStyle(Paint.Style.STROKE);
        for (int pass = 0; pass < 2; pass++) {
            if (pass == 1) {
                p.setStyle(Paint.Style.FILL);
                p.setShader(new RadialGradient(cx - R * .35f, cy - R * .4f, R * 1.25f, 0xFF7C6CFF, 0xFF0B0820, Shader.TileMode.CLAMP));
                cv.drawCircle(cx, cy, R, p);
                p.setShader(null);
                p.setStyle(Paint.Style.STROKE);
            }
            for (int i = 0; i < n; i++) {
                float y = 1f - 2f * (i + .5f) / n, r = (float) Math.sqrt(1f - y * y), a = i * 2.399963f;
                float x = (float) Math.cos(a) * r, z = (float) Math.sin(a) * r;
                float x1 = x * cy2 + z * sy, z1 = -x * sy + z * cy2;
                float y1 = y * cp - z1 * sp, z2 = y * sp + z1 * cp;
                boolean front = z2 > 0;
                if ((pass == 0) == front) continue;
                float sd = (float) Math.abs(Math.sin(i * 12.9898));
                float len = R * (.18f + 1.25f * sd * sd) * k;
                float hue = (float) (((Math.atan2(z1, x1) / (2 * Math.PI) + .5) * 360 + y * 70 + 360) % 360);
                float bx = cx + x1 * R, by = cy - y1 * R, ex = cx + x1 * (R + len), ey = cy - y1 * (R + len);
                p.setStrokeWidth(u * (front ? 1.8f : 1.1f));
                p.setColor(hsl(hue, 1f, front ? .66f : .5f, front ? 235 : 110));
                cv.drawLine(bx, by, ex, ey, p);
            }
        }
        cv.save();
        cv.rotate(-14f, cx, cy);
        p.setShader(new LinearGradient(cx - S * .4f, 0, cx + S * .4f, 0,
            new int[]{hsl(300f, 1f, .7f, 255), hsl(190f, 1f, .75f, 255), hsl(60f, 1f, .7f, 255)}, null, Shader.TileMode.CLAMP));
        p.setStrokeWidth(u * 2f);
        p.setAlpha(210);
        cv.drawOval(new RectF(cx - S * .4f, cy - S * .1f, cx + S * .4f, cy + S * .1f), p);
        p.setShader(null);
        cv.restore();
    }

    /* Wave terrain: perspective grid, progress ridge at today's completion */
    static void terrain(Canvas cv, int w, int h, int pct, float drift) {
        int NX = 34, NY = 20;
        float AX = 1.08f, cA = (float) Math.cos(AX), sA = (float) Math.sin(AX), CAM = 4.9f;
        float Fx = w * 1.15f, Fy = h * 1.25f, cx = w / 2f, cy = h * .62f;
        float jm = Math.min(100, Math.max(0, pct)) / 100f * (NY - 1);
        float[][] X = new float[NY][NX], Y = new float[NY][NX];
        float flow = drift * .35f;
        for (int j = 0; j < NY; j++) {
            float y = (j / (float) (NY - 1) - .5f) * 5.6f, rj = j - jm;
            float ridge = .42f * (float) Math.exp(-(rj / 1.5f) * (rj / 1.5f));
            for (int i = 0; i < NX; i++) {
                float x = (i / (float) (NX - 1) - .5f) * 6.4f;
                float z = (.24f * (float) (Math.sin(x * 2.1 + flow * .7 + y * .6) * Math.cos(y * 1.7 - flow * .55))
                    + .1f * (float) (Math.sin(x * 4.3 - flow * 1.1) * Math.sin(y * 3.1 + flow * .8)) + ridge) * 2.6f;
                float q1 = y * cA - z * sA, q2 = y * sA + z * cA, s = 1f / (CAM + q1);
                X[j][i] = cx + x * Fx * s;
                Y[j][i] = cy - q2 * Fy * s;
            }
        }
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        float u = Math.max(1f, w / 390f);
        for (int j = 0; j < NY; j++) {
            boolean done = j <= jm;
            float near = 1f - j / (float) (NY - 1);
            Path path = new Path();
            path.moveTo(X[j][0], Y[j][0]);
            for (int i = 1; i < NX - 1; i++) path.quadTo(X[j][i], Y[j][i], (X[j][i] + X[j][i + 1]) / 2f, (Y[j][i] + Y[j][i + 1]) / 2f);
            path.lineTo(X[j][NX - 1], Y[j][NX - 1]);
            p.setStrokeWidth((done ? 1.5f : 1.1f) * u);
            p.setColor(done ? hsl(186f, 1f, .58f + near * .14f, (int) (255 * (.2f + .55f * near))) : hsl(264f, .55f, .46f + near * .1f, (int) (255 * (.12f + .35f * near))));
            cv.drawPath(path, p);
        }
        p.setStrokeWidth(1f * u);
        p.setColor(hsl(186f, .7f, .62f, 36));
        for (int i = 0; i < NX; i += 3) {
            Path dp = new Path();
            dp.moveTo(X[0][i], Y[0][i]);
            for (int j = 1; j < NY; j++) dp.lineTo(X[j][i], Y[j][i]);
            cv.drawPath(dp, p);
        }
        int jr = Math.min(NY - 1, Math.round(jm));
        Path rp = new Path();
        rp.moveTo(X[jr][0], Y[jr][0]);
        for (int i = 1; i < NX - 1; i++) rp.quadTo(X[jr][i], Y[jr][i], (X[jr][i] + X[jr][i + 1]) / 2f, (Y[jr][i] + Y[jr][i + 1]) / 2f);
        rp.lineTo(X[jr][NX - 1], Y[jr][NX - 1]);
        p.setStrokeWidth(5f * u);
        p.setColor(hsl(186f, 1f, .7f, 60));
        cv.drawPath(rp, p);
        p.setStrokeWidth(2.2f * u);
        p.setColor(hsl(186f, 1f, .86f, 240));
        cv.drawPath(rp, p);
    }

    /* 2D ring: the classic flat spectrum */
    static void ring(Canvas cv, int w, int h, float k, float drift) {
        float S = formation(w, h), cx = w / 2f, cy = h / 2f, u = S / 1000f;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(u * 1.4f);
        p.setColor(hsl(262f, .9f, .75f, 90));
        cv.drawCircle(cx, cy, S * .27f, p);
        int n = 120;
        long[] sd = {(long) drift + 3};
        p.setStrokeWidth(u * 7f);
        for (int i = 0; i < n; i++) {
            double th = i * 2 * Math.PI / n;
            float cs = (float) Math.cos(th), sn = (float) Math.sin(th);
            float env = .5f + .5f * (float) Math.sin(th * 3 + drift * .1);
            float len = (.02f + .15f * rnd(sd) * env) * k;
            float a = S * .29f, e = a + len * S;
            p.setColor(hsl(hueAt(cs), 1f, .6f + (cs + 1f) / 2f * .2f, 235));
            cv.drawLine(cx + cs * a, cy + sn * a, cx + cs * e, cy + sn * e, p);
        }
    }
}
EOF

cat > $J/ColdWidgets.java <<'EOF'
package com.coldlogic.planner;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Build;
import android.os.SystemClock;
import android.widget.RemoteViews;
import org.json.JSONObject;
import java.util.Calendar;

public class ColdWidgets {
    static JSONObject state(Context c) {
        try {
            return new JSONObject(c.getSharedPreferences("cold_widget", Context.MODE_PRIVATE).getString("state", "{}"));
        } catch (Exception e) {
            return new JSONObject();
        }
    }

    static void refreshAll(Context c) {
        AppWidgetManager m = AppWidgetManager.getInstance(c);
        upd(c, m, ProgressWidget.class, 0);
        upd(c, m, NextWidget.class, 1);
        upd(c, m, ActionsWidget.class, 2);
        upd(c, m, FocusWidget.class, 3);
        upd(c, m, AuraWidget.class, 4);
    }

    static void upd(Context c, AppWidgetManager m, Class<?> k, int kind) {
        int[] ids = m.getAppWidgetIds(new ComponentName(c, k));
        if (ids == null || ids.length == 0) return;
        m.updateAppWidget(ids, build(c, kind));
    }

    static RemoteViews build(Context c, int kind) {
        if (kind == 0) return progress(c);
        if (kind == 1) return next(c);
        if (kind == 2) return actions(c);
        if (kind == 4) return auraView(c);
        return focus(c);
    }

    static PendingIntent open(Context c, String go, int code) {
        Intent i = new Intent(c, MainActivity.class);
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        if (go != null) i.putExtra("cl_go", go);
        return PendingIntent.getActivity(c, code, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    static String t12(String hhmm) {
        try {
            String[] p = hhmm.split(":");
            int h = Integer.parseInt(p[0]);
            int m = Integer.parseInt(p[1]);
            return (h < 10 ? "0" : "") + h + ":" + (m < 10 ? "0" : "") + m;
        } catch (Exception e) {
            return hhmm;
        }
    }

    static Bitmap ring(int pct) {
        int s = 200;
        Bitmap b = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
        Canvas cv = new Canvas(b);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(18f);
        p.setStrokeCap(Paint.Cap.ROUND);
        RectF r = new RectF(18f, 18f, s - 18f, s - 18f);
        p.setColor(0xFF23232F);
        cv.drawArc(r, 0f, 360f, false, p);
        if (pct > 0) {
            p.setColor(pct >= 80 ? 0xFF2DFFB4 : 0xFF22D3EE);
            cv.drawArc(r, -90f, 360f * Math.min(100, pct) / 100f, false, p);
        }
        return b;
    }

    static String style(JSONObject s, String key, String def) {
        JSONObject w = s.optJSONObject("wviz");
        return w == null ? def : w.optString(key, def);
    }

    static void viz(RemoteViews v, JSONObject s, String key, String def, int w, int h) {
        v.setImageViewBitmap(R.id.cl_viz, WidgetViz.draw(style(s, key, def), w, h, s.optInt("completionPct", 0)));
    }

    static RemoteViews progress(Context c) {
        JSONObject s = state(c);
        int pct = s.optInt("completionPct", 0);
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.cl_widget_progress);
        v.setImageViewBitmap(R.id.cl_ring, ring(pct));
        v.setTextViewText(R.id.cl_pct, pct + "%");
        v.setTextViewText(R.id.cl_sub, s.optInt("tasksDone", 0) + " of " + s.optInt("tasksTotal", 0) + " done");
        v.setTextViewText(R.id.cl_sub2, "Streak " + s.optInt("streak", 0) + "  ·  Lv " + s.optInt("level", 1));
        viz(v, s, "progress", "ring", 420, 420);
        v.setOnClickPendingIntent(R.id.cl_root, open(c, "day", 10));
        return v;
    }

    static RemoteViews next(Context c) {
        JSONObject s = state(c);
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.cl_widget_next);
        JSONObject a = s.optJSONObject("activeBlock");
        JSONObject n = s.optJSONObject("nextBlock");
        String label = "NEXT";
        String when = "";
        String name = "Nothing scheduled";
        if (a != null && !a.optBoolean("done", false)) {
            label = "NOW";
            name = a.optString("name", "");
            when = t12(a.optString("start", ""));
        } else if (n != null) {
            label = "NEXT";
            name = n.optString("name", "");
            when = t12(n.optString("start", ""));
        }
        v.setTextViewText(R.id.cl_label, label);
        v.setTextViewText(R.id.cl_when, when);
        v.setTextViewText(R.id.cl_name, name);
        v.setTextViewText(R.id.cl_left, s.optInt("tasksDone", 0) + "/" + s.optInt("tasksTotal", 0));
        viz(v, s, "next", "terrain", 640, 220);
        v.setOnClickPendingIntent(R.id.cl_root, open(c, "day", 11));
        return v;
    }

    static RemoteViews actions(Context c) {
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.cl_widget_actions);
        viz(v, state(c), "actions", "orbital", 640, 220);
        v.setOnClickPendingIntent(R.id.cl_a1, open(c, "day", 21));
        v.setOnClickPendingIntent(R.id.cl_a2, open(c, "workout", 22));
        v.setOnClickPendingIntent(R.id.cl_a3, open(c, "fuel", 23));
        v.setOnClickPendingIntent(R.id.cl_a4, open(c, "water", 24));
        return v;
    }

    static RemoteViews focus(Context c) {
        JSONObject s = state(c);
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.cl_widget_focus);
        double h = s.optInt("focusMin", 0) / 60.0;
        v.setTextViewText(R.id.cl_fh, String.format(java.util.Locale.US, "%.1f H", h));
        viz(v, s, "focus", "orb", 560, 220);
        String cut = s.optString("cutoff", "22:20");
        boolean on = s.optBoolean("sleepOn", true);
        v.setTextViewText(R.id.cl_cut, on ? "Cutoff " + t12(cut) : "Cutoff off");
        if (on && Build.VERSION.SDK_INT >= 24) {
            try {
                String[] p = cut.split(":");
                Calendar t = Calendar.getInstance();
                t.set(Calendar.HOUR_OF_DAY, Integer.parseInt(p[0]));
                t.set(Calendar.MINUTE, Integer.parseInt(p[1]));
                t.set(Calendar.SECOND, 0);
                t.set(Calendar.MILLISECOND, 0);
                if (t.getTimeInMillis() <= System.currentTimeMillis()) t.add(Calendar.DAY_OF_MONTH, 1);
                long base = SystemClock.elapsedRealtime() + (t.getTimeInMillis() - System.currentTimeMillis());
                v.setChronometerCountDown(R.id.cl_chr, true);
                v.setChronometer(R.id.cl_chr, base, null, true);
            } catch (Exception e) {
                v.setChronometer(R.id.cl_chr, SystemClock.elapsedRealtime(), null, false);
            }
        }
        v.setOnClickPendingIntent(R.id.cl_root, open(c, "day", 31));
        return v;
    }

    static RemoteViews auraView(Context c) {
        JSONObject s = state(c);
        int pct = s.optInt("completionPct", 0);
        RemoteViews v = new RemoteViews(c.getPackageName(), R.layout.cl_widget_aura);
        viz(v, s, "aura", "aura", 520, 520);
        v.setTextViewText(R.id.cl_apct, pct + "%");
        v.setTextViewText(R.id.cl_asub, s.optInt("tasksDone", 0) + "/" + s.optInt("tasksTotal", 0) + " done  ·  Streak " + s.optInt("streak", 0));
        v.setOnClickPendingIntent(R.id.cl_root, open(c, "day", 41));
        return v;
    }
}
EOF

for K in "Progress:0" "Next:1" "Actions:2" "Focus:3" "Aura:4"; do
N=${K%%:*}; I=${K##*:}
cat > $J/${N}Widget.java <<EOF
package com.coldlogic.planner;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;

public class ${N}Widget extends AppWidgetProvider {
    @Override
    public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        for (int id : ids) {
            manager.updateAppWidget(id, ColdWidgets.build(context, $I));
        }
    }
}
EOF
done

cat > $R/drawable/cl_widget_bg.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <solid android:color="#00000000" />
</shape>
EOF
cat > $R/drawable/cl_btn_bg.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <solid android:color="#33000000" />
    <corners android:radius="14dp" />
</shape>
EOF

cat > $R/layout/cl_widget_progress.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent">
    <ImageView
        android:id="@+id/cl_viz"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:contentDescription="Visualizer"
        android:scaleType="centerCrop" />
    <LinearLayout
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:gravity="center_vertical"
    android:orientation="horizontal"
    android:padding="12dp">
    <ImageView
        android:id="@+id/cl_ring"
        android:layout_width="78dp"
        android:layout_height="78dp"
        android:contentDescription="Completion ring"
        android:scaleType="fitCenter" />
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:layout_marginStart="10dp"
        android:layout_weight="1"
        android:orientation="vertical">
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_pct"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#F2F2F7"
            android:textSize="26sp"
            android:textStyle="bold" />
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_sub"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#A0A0B2"
            android:textSize="12sp" />
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_sub2"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#A0A0B2"
            android:textSize="12sp" />
    </LinearLayout>
</LinearLayout>
</FrameLayout>
EOF

cat > $R/layout/cl_widget_next.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent">
    <ImageView
        android:id="@+id/cl_viz"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:contentDescription="Visualizer"
        android:scaleType="centerCrop" />
    <LinearLayout
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:gravity="center_vertical"
    android:orientation="horizontal"
    android:padding="14dp">
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:layout_weight="1"
        android:orientation="vertical">
        <LinearLayout
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:orientation="horizontal">
            <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
                android:id="@+id/cl_label"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:textColor="#22D3EE"
                android:textSize="11sp"
                android:textStyle="bold" />
            <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
                android:id="@+id/cl_when"
                android:layout_width="wrap_content"
                android:layout_height="wrap_content"
                android:layout_marginStart="8dp"
                android:textColor="#A0A0B2"
                android:textSize="11sp" />
        </LinearLayout>
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_name"
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#F2F2F7"
            android:textSize="18sp"
            android:textStyle="bold" />
    </LinearLayout>
    <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
        android:id="@+id/cl_left"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:textColor="#A0A0B2"
        android:textSize="14sp" />
</LinearLayout>
</FrameLayout>
EOF

cat > $R/layout/cl_widget_actions.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent">
    <ImageView
        android:id="@+id/cl_viz"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:contentDescription="Visualizer"
        android:scaleType="centerCrop" />
    <LinearLayout
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:gravity="center_vertical"
    android:orientation="horizontal"
    android:padding="8dp">
    <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
        android:id="@+id/cl_a1"
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_margin="3dp"
        android:layout_weight="1"
        android:background="@drawable/cl_btn_bg"
        android:gravity="center"
        android:text="DAY"
        android:textColor="#F2F2F7"
        android:textSize="12sp"
        android:textStyle="bold" />
    <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
        android:id="@+id/cl_a2"
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_margin="3dp"
        android:layout_weight="1"
        android:background="@drawable/cl_btn_bg"
        android:gravity="center"
        android:text="WORK-OUT"
        android:textColor="#F2F2F7"
        android:textSize="12sp"
        android:textStyle="bold" />
    <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
        android:id="@+id/cl_a3"
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_margin="3dp"
        android:layout_weight="1"
        android:background="@drawable/cl_btn_bg"
        android:gravity="center"
        android:text="FUEL"
        android:textColor="#F2F2F7"
        android:textSize="12sp"
        android:textStyle="bold" />
    <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
        android:id="@+id/cl_a4"
        android:layout_width="0dp"
        android:layout_height="match_parent"
        android:layout_margin="3dp"
        android:layout_weight="1"
        android:background="@drawable/cl_btn_bg"
        android:gravity="center"
        android:text="+250 ML"
        android:textColor="#22D3EE"
        android:textSize="12sp"
        android:textStyle="bold" />
</LinearLayout>
</FrameLayout>
EOF

cat > $R/layout/cl_widget_focus.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent">
    <ImageView
        android:id="@+id/cl_viz"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:contentDescription="Visualizer"
        android:scaleType="centerCrop" />
    <LinearLayout
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:gravity="center_vertical"
    android:orientation="horizontal"
    android:padding="14dp">
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:layout_weight="1"
        android:orientation="vertical">
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:text="FOCUS TODAY"
            android:textColor="#A0A0B2"
            android:textSize="10sp"
            android:textStyle="bold" />
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_fh"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#F2F2F7"
            android:textSize="24sp"
            android:textStyle="bold" />
    </LinearLayout>
    <LinearLayout
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:layout_weight="1"
        android:gravity="end"
        android:orientation="vertical">
        <TextView
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_cut"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#A0A0B2"
            android:textSize="10sp"
            android:textStyle="bold" />
        <Chronometer
        android:shadowColor="#CC000000"
        android:shadowRadius="8"
            android:id="@+id/cl_chr"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:textColor="#F59E0B"
            android:textSize="22sp"
            android:textStyle="bold" />
    </LinearLayout>
</LinearLayout>
</FrameLayout>
EOF

cat > $R/layout/cl_widget_aura.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<FrameLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/cl_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@drawable/cl_widget_bg"
    android:padding="6dp">
    <ImageView
        android:id="@+id/cl_viz"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:contentDescription="Icy aura"
        android:scaleType="fitCenter" />
    <LinearLayout
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_gravity="bottom|start"
        android:layout_margin="8dp"
        android:orientation="vertical">
        <TextView
            android:id="@+id/cl_apct"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:shadowColor="#000000"
            android:shadowRadius="6"
            android:textColor="#F2F2F7"
            android:textSize="20sp"
            android:textStyle="bold" />
        <TextView
            android:id="@+id/cl_asub"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:shadowColor="#000000"
            android:shadowRadius="6"
            android:textColor="#C4C4D6"
            android:textSize="10sp" />
    </LinearLayout>
</FrameLayout>
EOF

for K in "progress:110:110:2:2" "next:250:55:4:1" "actions:250:55:4:1" "focus:180:55:3:1" "aura:180:180:3:3"; do
IFS=: read N W H TW TH <<< "$K"
cat > $R/xml/cl_widget_$N.xml <<EOF
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:description="@string/cl_w_$N"
    android:initialLayout="@layout/cl_widget_$N"
    android:minHeight="${H}dp"
    android:minWidth="${W}dp"
    android:resizeMode="horizontal|vertical"
    android:targetCellHeight="$TH"
    android:targetCellWidth="$TW"
    android:updatePeriodMillis="1800000"
    android:widgetCategory="home_screen" />
EOF
done

cat > $R/values/cl_widgets.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="cl_w_progress">Today progress ring, streak and level</string>
    <string name="cl_w_next">The current or next block of your day</string>
    <string name="cl_w_actions">Quick buttons: Day, Work-out, Fuel, +250 ml water</string>
    <string name="cl_w_aura">Icy aura: rays that grow with your day, plus completion and streak</string>
    <string name="cl_w_focus">Focus hours today and a countdown to your sleep cutoff</string>
</resources>
EOF

python3 - <<'PY'
m='android/app/src/main/AndroidManifest.xml'
s=open(m,encoding='utf-8').read()
if 'ProgressWidget' not in s:
    r=''
    for n,x in (('ProgressWidget','progress'),('NextWidget','next'),('ActionsWidget','actions'),('FocusWidget','focus'),('AuraWidget','aura')):
        r+=('    <receiver android:name=".%s" android:exported="true">\n'
            '        <intent-filter><action android:name="android.appwidget.action.APPWIDGET_UPDATE" /></intent-filter>\n'
            '        <meta-data android:name="android.appwidget.provider" android:resource="@xml/cl_widget_%s" />\n'
            '    </receiver>\n')%(n,x)
    assert s.count('</application>')==1
    s=s.replace('</application>',r+'</application>')
    open(m,'w',encoding='utf-8').write(s)
PY
touch /tmp/widgets_on
echo "Widgets added"
