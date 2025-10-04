# Password Manager App

A secure Flutter password manager app with Google Sign-In authentication and local password storage.

## Features

- **Google Sign-In Authentication**: Secure login using Google accounts
- **Password Management**: Add, edit, delete, and view saved passwords
- **Local Storage**: Passwords are stored locally using SharedPreferences
- **Password Generation**: Built-in strong password generator
- **Copy to Clipboard**: Easy copying of usernames and passwords
- **Modern UI**: Clean and intuitive Material Design interface

## Setup Instructions

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Google Sign-In Configuration

#### For Android:
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable the Google Sign-In API
4. Create OAuth 2.0 credentials for Android
5. Download the `google-services.json` file
6. Place it in `android/app/` directory

#### For iOS:
1. In the same Google Cloud Console project
2. Create OAuth 2.0 credentials for iOS
3. Download the `GoogleService-Info.plist` file
4. Add it to your iOS project in Xcode

### 3. Run the App

```bash
flutter run
```

## App Structure

### Pages
- **Sign In Page**: Google authentication and app introduction
- **Password List Page**: Main dashboard showing all saved passwords
- **Add/Edit Password Page**: Form to add new passwords or edit existing ones

### Models
- **PasswordEntry**: Data model for password entries with JSON serialization

### Services
- **PasswordService**: Handles local storage and retrieval of passwords

## Usage

1. **Sign In**: Tap "Sign in with Google" to authenticate
2. **Add Password**: Tap the + button to add a new password entry
3. **Edit Password**: Tap on any password card to edit it
4. **Delete Password**: Use the menu on password cards to delete entries
5. **Generate Password**: Use the "Generate Strong Password" button for secure passwords
6. **Copy Passwords**: Tap the copy icon to copy passwords to clipboard

## Security Notes

- Passwords are stored locally on the device
- No data is sent to external servers (except Google authentication)
- Consider implementing encryption for production use
- The app uses SharedPreferences for local storage

## Dependencies

- `google_sign_in`: Google authentication
- `shared_preferences`: Local data storage
- `json_annotation` & `json_serializable`: JSON serialization
- `build_runner`: Code generation

## Development

To regenerate JSON serialization code after model changes:

```bash
flutter packages pub run build_runner build
```

## Future Enhancements

- Password encryption
- Biometric authentication
- Password strength analysis
- Categories/tags for passwords
- Export/import functionality
- Cloud sync capabilities