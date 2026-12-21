# Islamic apps

Small web apps that work on iPhone, Android and desktop. Open one in the phone's browser and add it to the home screen to install it; they work offline after the first visit.

## Quran sura quiz — [`sura-quiz/`](sura-quiz/)

Pick which ajza' to study and get multiple-choice quizzes on the suras in them: their order, number of verses, Makki or Madani, and the juz and hizb (of 60) each one starts in. Includes a study table and a retry of your mistakes.

Verse counts follow the Hafs ʿan ʿĀṣim reading (6,236 verses); juz/hizb boundaries and Makki/Madani labels follow the standard Madinah mushaf.

**Install:** iPhone — open in Safari → Share → *Add to Home Screen*. Android — open in Chrome → *Install app*.

**Updating:** after changing files in an app, bump `VERSION` at the top of its `sw.js` so installed copies pick up the change.

## Native iOS and Android apps (Capacitor)

The same `sura-quiz/` files are packaged as store apps with [Capacitor](https://capacitorjs.com). App ID `com.omaraaki.suraquiz`, name **Sura Quiz**. In the native app, answers also give a short vibration.

You need: Node.js, **Xcode** (iOS) and **Android Studio** (Android).

```bash
npm install          # once
npm run sync         # after any change in sura-quiz/: copies it into ios/ and android/
npm run ios          # opens the iOS project in Xcode
npm run android      # opens the Android project in Android Studio
npm run assets       # only if you change assets/logo.png: regenerates icons and splash screens
```

- **iOS release:** in Xcode pick your team under *Signing & Capabilities*, raise *Version/Build*, then *Product → Archive* and upload to App Store Connect.
- **Android release (Google Play):**
  1. Once: `bash scripts/make-upload-key.sh` creates your upload key at `~/keys/sura-quiz-upload.jks` and `android/keystore.properties`. You choose the password; neither file goes to GitHub. Back up the key and save the password in a password manager.
  2. Each release: raise `versionCode` (and `versionName`) in `android/app/build.gradle`, then `npm run release:android`, then upload `android/app/build/outputs/bundle/release/app-release.aab` to Play Console.
  3. Store listing text, form answers, icon, feature graphic and screenshots: [`store/sura-quiz/`](store/sura-quiz/listing.md).
- **Privacy policy URL** for both stores: https://omaraaki2025.github.io/islamic-apps/privacy.html
