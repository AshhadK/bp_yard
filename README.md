# BP Yard

A Flutter app for keeping a record of blood pressure readings, stored in Cloud Firestore.

## Features

- Record systolic and diastolic values with scroll pickers (10 to 160, in steps of 5)
- Separate records for two profiles: **Dadda** and **Ammi**
- Date, day and time added automatically
- View readings by month, with averages
- Delete one or all readings, with undo
- Email/password and Google sign-in (Firebase Authentication), or continue without login

## Known limitations

- **Excel export does not save a file.** The file-writing code in `lib/excel.dart` is commented out, although the app shows an "exported" message.
- Month collections do not include the year, so the same month from different years is mixed together.
- Readings above 160 cannot be entered.
- Readings are not linked to the signed-in user. Everyone using the same Firebase project sees the same data.
- Email/password sign-in does not move to the next screen after success.
- Email verification is written but not connected to the app.
- Only Android is configured for Firebase.

## Tech stack

- Flutter 3.22 or newer, Dart 3.4 or newer
- Firebase: `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in`
- `intl`, `google_fonts`, `syncfusion_flutter_xlsio`, `permission_handler`

## Getting started

1. Clone and install packages:

   ```bash
   git clone https://github.com/AshhadK/bp_yard.git
   cd bp_yard
   flutter pub get
   ```

2. Connect your own Firebase project:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

3. In the Firebase console, enable **Email/Password** and **Google** sign-in, and create a **Firestore** database. For Google sign-in on Android, add your app's SHA-1 fingerprint.

4. Run:

   ```bash
   flutter run
   ```

## Data model

| Collection | Contents |
|---|---|
| `readings<Month>` | Dadda's readings, for example `readingsMarch` |
| `readingsAmmi<Month>` | Ammi's readings |

Each document has `date`, `day`, `time`, `systolic` and `diastolic`.

## Project structure

```
lib/
├── main.dart             # Firebase setup and app entry
├── home_base_page.dart   # Start screen background
├── excel.dart            # Excel export
├── screens/              # Login, signup, set BP, readings list
├── services/             # Authentication
└── widget/               # Reusable widgets
```

## Disclaimer

This app only keeps a record of readings. It does not provide medical advice.
