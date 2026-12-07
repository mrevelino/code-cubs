# Putting Code Cubs on Google Play

The Android app is a small wrapper around the game in `../index.html`. Every build copies in the latest game, so change the game there and rebuild.

- Package name: `io.github.mrevelino.codecubs` (permanent once you publish)
- Works on Android 8.0 and newer, phones and tablets
- No internet permission, no ads, no data collected
- Voice uses the device's own text-to-speech

## 1. Try it on your tablet

1. Run `build-test-apk.ps1`. It makes `CodeCubs-test.apk`, two folders up from this one.
2. Copy that file to the tablet (USB cable, Google Drive or email).
3. Open it on the tablet. Android asks you to allow installs from that app (Files or Chrome). Allow it, then tap Install.

If there's no voice, open the tablet's Settings, search for "Text-to-speech", and make sure an English voice is installed.

## 2. Make your upload key (once)

Run `make-upload-key.ps1` in PowerShell. It asks you to choose a password and a few details (your name and country are enough).

It creates two files here: `upload-key.jks` and `keystore.properties`.

- **Back them up** somewhere safe, like a USB stick or a password manager. You need them for every update.
- **Never put them on GitHub.** They are already listed in `.gitignore`.
- If you lose them, Google can reset your upload key, but it takes a few days.

## 3. Build the file for Google Play

Run `build-release.ps1`. It makes `CodeCubs-release.aab`, which is the file you upload. Google Play takes `.aab` files, not `.apk`.

For every update after the first, raise `versionCode` in `app/build.gradle` (1, then 2, then 3) and `versionName` (1.0, then 1.1), then build again.

## 4. Set up Google Play Console

1. Sign up at https://play.google.com/console. It costs a one-time US$25 and needs ID verification.
2. **New personal accounts must run a closed test first:** at least 12 testers opted in for 14 days in a row before you can publish to everyone. Family and friends with Android devices count.
3. Create the app: name **Code Cubs**, default language English, App, Free.

### App content section

| Question | Answer |
| --- | --- |
| Privacy policy | https://mrevelino.github.io/code-cubs/privacy.html |
| App access | All functionality is available without special access |
| Ads | No, my app does not contain ads |
| Content rating | Fill in the questionnaire. The answers are all "No", so it comes out as rated for everyone |
| Target audience | Ages 5 and under, and 6 to 8. This puts the app under the Families policy, which it already meets. |
| Data safety | No data collected, no data shared |
| Government app / financial / health | No |

### Store listing

- **App icon:** a 512 × 512 PNG
- **Feature graphic:** a 1024 × 500 PNG
- **Screenshots:** at least 2 phone screenshots. Tablet screenshots (7-inch and 10-inch) are also worth adding, because tablets suit this game.

Short description (80 characters max):

> Fun coding games for 4 to 6 year olds. No reading, no ads, works offline.

Full description:

> Code Cubs teaches the first ideas of coding through ten playful games made for children aged 4 to 6. Every game reads its instructions out loud, so no reading is needed.
>
> THE GAMES
> • Robot Road: plan arrow steps to guide the robot to the star
> • What Comes Next?: finish the pattern
> • Sorting Machine: if it is red, it goes here, if not, it goes there
> • Froggy Loop: repeat hops to reach the fly
> • Bug Hunt: find the wrong arrow and fix it
> • Story Steps: put a story in the right order
> • Animal Band: watch, listen and play the tune back
> • Secret Code: use a key to crack a code
> • Pixel Painter: copy a picture square by square
> • Rocket Count: add and take away fuel to launch the rocket
>
> Each game has 10 levels, from easy to tricky. Children earn stars and collect 50 stickers along the way.
>
> MADE FOR YOUNG CHILDREN
> • No ads and no in-app purchases
> • No accounts, and no data collected
> • Works offline
> • Big buttons, made for small fingers
> • A "For grown-ups" section explains what each game teaches

## 5. Upload and publish

1. In Play Console, go to Testing, then Closed testing. Create a track, add your testers' email addresses, and upload `CodeCubs-release.aab`.
2. Turn on **Play App Signing** when asked. Google then keeps the final signing key, and your upload key only proves the upload is yours.
3. Send the opt-in link to your testers. After 14 days with 12 or more testers, apply for production access.
4. Once approved, create a production release with the same `.aab` file and send it for review. The first review often takes a few days.
