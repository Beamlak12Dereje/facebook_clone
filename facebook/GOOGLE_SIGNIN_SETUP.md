# Google Sign-In with Supabase OAuth Setup

This document provides instructions for setting up Google Sign-In with Supabase OAuth in your Flutter Facebook clone app.

## Prerequisites

1. **Supabase Project**: You should have a Supabase project set up with the following credentials:
   - Project URL: `https://hztxuukoahwkkpqantyz.supabase.co`
   - Anon Public Key: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6dHh1dWtvYWh3a2twcWFudHl6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU0MTk1MzMsImV4cCI6MjA4MDk5NTUzM30.j8AOXcSJMr1tU_tLU2FOkxrxXwNIysVVv434NWaqXLo`

2. **Google OAuth Credentials**:
   - Web Client ID: `1096762480836-pk3tggek10mppe4jnfngl25kqvn8876r.apps.googleusercontent.com`
   - Web Client Secret: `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`

3. **Android Configuration**:
   - Application ID: `com.example.app`
   - Deep link callback: `com.example.app://login-callback`

## Supabase Configuration

### 1. Enable Google OAuth Provider

1. Go to your Supabase Dashboard
2. Navigate to Authentication > Providers
3. Enable Google provider
4. Add your Google OAuth credentials:
   - Client ID: `1096762480836-pk3tggek10mppe4jnfngl25kqvn8876r.apps.googleusercontent.com`
   - Client Secret: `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`

### 2. Configure Redirect URLs

Add the following redirect URLs in your Supabase Auth settings:

- `com.example.app://login-callback` (for Android deep linking)
- `http://localhost:3000/auth/callback` (for local development if needed)

## Google Cloud Console Setup

### 1. Create OAuth 2.0 Credentials

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable the Google+ API
4. Go to Credentials > Create Credentials > OAuth 2.0 Client IDs
5. Create credentials for:
   - **Web application** (for Supabase)
   - **Android** (for mobile app)

### 2. Configure Android OAuth Client

For the Android OAuth client:
- **Application type**: Android
- **Package name**: `com.example.app`
- **SHA-1 certificate fingerprint**: Add your debug/release SHA-1 fingerprints

To get your SHA-1 fingerprint:
```bash
# For debug keystore
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# For release keystore (if you have one)
keytool -list -v -keystore /path/to/your/keystore.jks -alias your_alias_name
```

## Flutter App Configuration

### 1. Dependencies

The following dependencies have been added to `pubspec.yaml`:

```yaml
dependencies:
  supabase_flutter: ^2.5.6
  google_sign_in: ^6.2.1
  url_launcher: ^6.3.0
```

### 2. Android Configuration

The `android/app/src/main/AndroidManifest.xml` has been configured with:

- Internet permission
- Deep link intent filter for OAuth callback
- Proper application ID

### 3. Assets

Add a Google logo image to `assets/images/google_logo.png` for the sign-in button.

## Features Implemented

### 1. Authentication Service (`lib/services/supabase_service.dart`)

- Supabase initialization
- Google Sign-In integration
- Email/password authentication
- Session management
- Sign-out functionality

### 2. UI Components

- **Google Sign-In Button** (`lib/widgets/google_sign_in_button.dart`): Reusable button component
- **Updated Login Page**: Includes Google sign-in option
- **Updated Registration Page**: Includes Google sign-in option
- **Auth Wrapper** (`lib/auth_wrapper.dart`): Handles authentication state

### 3. Navigation Flow

1. **Splash Screen**: Checks authentication status
2. **Login/Registration**: Provides email and Google sign-in options
3. **Home Page**: Main app interface with sign-out option
4. **Deep Link Handling**: Processes OAuth callbacks

## Usage

### Google Sign-In Flow

1. User taps "Continue with Google" button
2. Google Sign-In dialog opens
3. User selects Google account and grants permissions
4. App receives OAuth tokens
5. Tokens are sent to Supabase for authentication
6. User is redirected to the home page
7. Session is persisted for future app launches

### Email/Password Flow

1. User enters email and password
2. Credentials are sent to Supabase
3. On success, user is redirected to home page
4. Session is persisted

### Sign-Out

1. User taps profile icon in home page
2. Selects "Sign Out" from menu
3. Session is cleared from Supabase
4. User is redirected to login page

## Testing

### 1. Test Google Sign-In

```bash
flutter run
```

1. Navigate to login page
2. Tap "Continue with Google"
3. Complete Google authentication
4. Verify successful login and navigation to home page

### 2. Test Deep Linking

You can test deep linking using ADB:

```bash
adb shell am start \
  -W -a android.intent.action.VIEW \
  -d "com.example.app://login-callback" \
  com.example.app
```

## Troubleshooting

### Common Issues

1. **Google Sign-In fails**: 
   - Verify SHA-1 fingerprints are correct
   - Check package name matches exactly
   - Ensure Google+ API is enabled

2. **Deep linking not working**:
   - Verify intent filter in AndroidManifest.xml
   - Check application ID matches

3. **Supabase authentication fails**:
   - Verify project URL and anon key
   - Check Google OAuth provider is enabled
   - Verify redirect URLs are configured

### Debug Steps

1. Check Flutter logs: `flutter logs`
2. Check Android logs: `adb logcat`
3. Verify network requests in Supabase dashboard
4. Test authentication in Supabase Auth logs

## Security Notes

- Never commit OAuth secrets to version control
- Use environment variables for production
- Implement proper error handling
- Validate user sessions on app startup
- Use HTTPS for all production URLs

## Next Steps

1. Add proper error handling and user feedback
2. Implement password reset functionality
3. Add profile management features
4. Implement proper loading states
5. Add offline authentication caching
6. Set up proper release signing for production