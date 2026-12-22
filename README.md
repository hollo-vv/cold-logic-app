# COLD LOGIC – Android app

The Android build of **COLD LOGIC**, a personal daily planner (dark glass design, works offline). The app is the web app wrapped with [Capacitor](https://capacitorjs.com/), so the code in `www/` is the same as the website:
https://github.com/hollo-vv/cold-logic · https://hollo-vv.github.io/cold-logic/

- App id: `com.coldlogic.planner`
- Debug APK built by GitHub Actions (`.github/workflows/build-apk.yml`), signed with a permanent key kept in a repository secret, so updates install over the old version.

## Install

1. On your phone open this repo's **Releases → `latest-apk`** and download the `.apk`.
2. Open it and allow *Install unknown apps* when asked.
3. In Android Settings → Apps → COLD LOGIC, set battery to *Unrestricted* and allow *Alarms & reminders* so reminders arrive while the phone is locked.

## Update

Open the app and use the in-app updater. Your data stays on the device, and Google sign-in carries over because the signing key never changes.

## Features

Day timeline with several layouts, Pomodoro and Focus Lock with ambient sounds, Academics (timetable, attendance, exams), Work-out, Fuel, Money, a passcode-protected Diary with timeline, optional Google sign-in cloud sync, and local backup export/import. A new install starts empty and you add your own routine.

## Repo layout

| Path | What it is |
|---|---|
| `www/` | The web app (`index.html`, `sw.js`, `manifest.json`, `sounds/`, icons) |
| `capacitor.config.json`, `package.json` | Capacitor setup |
| `.github/workflows/build-apk.yml` | Builds and publishes the APK |
| `tools/` | Helper scripts (icons, optional add-ons) |
| `play/` | Privacy-policy and store assets (the app is sideloaded, not on Google Play) |
| `HOW-TO-BUILD-APP.txt` | Plain step-by-step for building the APK yourself |

## Build it yourself

1. Fork or upload this repo to your GitHub account.
2. Open **Actions → Build Android APK → Run workflow** and wait a few minutes.
3. Download the APK from the run's artifacts or from the release.

To publish updates, push the new web files into `www/`; the workflow rebuilds the APK.

## Notes

Never commit signing keys or passwords. The sign-in keys in `www/firebase-config.js` and `www/app-config.js` are public identifiers and are safe to publish.
