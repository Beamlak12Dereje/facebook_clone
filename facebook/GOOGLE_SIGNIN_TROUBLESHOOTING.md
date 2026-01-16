# Google Sign-In Troubleshooting Guide

## Error: ApiException: 10 (API_NOT_CONNECTED)

This error typically occurs when the Google Sign-In is not properly configured. Here are the steps to fix it:

### Step 1: Get Your SHA-1 Fingerprint

You need to get your app's SHA-1 fingerprint and add it to Google Cloud Console.

#### For Windows (using PowerShell):

```powershell
# Navigate to your Java installation (adjust path as needed)
cd "C:\Program Files\Java\jdk-11.0.x\bin"  # or wherever your Java is installed

# For debug keystore
.\keytool.exe -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

#### Alternative method using Android Studio:

1. Open Android Studio
2. Go to **Build** > **Generate Signed Bundle / APK**
3. Select **APK** and click **Next**
4. Click **Create new...** or use existing keystore
5. The SHA-1 will be displayed

#### Using Gradle (easiest method):

```bash
cd facebook/android
./gradlew signingReport
```

Look for the SHA1 fingerprint in the output under `Variant: debug`.

### Step 2: Configure Google Cloud Console

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Select your project or create a new one
3. Go to **APIs & Services** > **Credentials**
4. Click **Create Credentials** > **OAuth 2.0 Client IDs**
5. Select **Android** as application type
6. Enter:
   - **Name**: Your app name
   - **Package name**: `com.example.app`
   - **SHA-1 certificate fingerprint**: The SHA-1 you got from Step 1

### Step 3: Download google-services.json

1. In Google Cloud Console, go to **Project Settings**
2. Click **Add app** > **Android**
3. Enter package name: `com.example.app`
4. Download the `google-services.json` file
5. Place it in `facebook/android/app/google-services.json`

### Step 4: Update Supabase Configuration

1. Go to your Supabase Dashboard
2. Navigate to **Authentication** > **Providers**
3. Enable **Google** provider
4. Add your Google OAuth credentials:
   - **Client ID**: `1096762480836-pk3tggek10mppe4jnfngl25kqvn8876r.apps.googleusercontent.com`
   - **Client Secret**: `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`
5. Add redirect URLs:
   - `com.example.app://login-callback`
   - `https://hztxuukoahwkkpqantyz.supabase.co/auth/v1/callback`

### Step 5: Clean and Rebuild

```bash
cd facebook
flutter clean
flutter pub get
flutter build apk --debug
```

## Alternative Solution: Use Web-Only Google Sign-In

If the above doesn't work, you can use a web-based approach:

### Update the Supabase Service

Replace the Google Sign-In method with this web-based approach:

```dart
// Alternative Google Sign In using web flow
static Future<AuthResponse?> signInWithGoogleWeb() async {
  try {
    final response = await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'com.example.app://login-callback',
    );
    return response;
  } catch (e) {
    throw Exception('Google web sign-in failed: $e');
  }
}
```

## Quick Fix: Temporary Solution

If you need a quick fix for testing, you can temporarily disable Google Sign-In and use only email/password authentication:

1. Comment out the Google Sign-In button in login and registration pages
2. Use only email/password authentication for now
3. Set up Google Sign-In properly later

## Common Issues and Solutions

### Issue 1: "Developer Error" in Google Sign-In Dialog

**Solution**: The SHA-1 fingerprint is incorrect or missing from Google Cloud Console.

### Issue 2: "Sign-in failed" with no specific error

**Solution**: 
1. Check if Google+ API is enabled in Google Cloud Console
2. Verify the package name matches exactly
3. Ensure the OAuth client is configured for Android

### Issue 3: "Network Error"

**Solution**:
1. Check internet connection
2. Verify Supabase URL and keys are correct
3. Check if the device/emulator has Google Play Services

### Issue 4: App crashes on Google Sign-In

**Solution**:
1. Check if Google Play Services is installed on the device/emulator
2. Update Google Play Services
3. Use a physical device instead of emulator

## Testing Steps

1. **Test on Physical Device**: Google Sign-In works better on physical devices
2. **Check Logs**: Use `flutter logs` to see detailed error messages
3. **Test Email Auth First**: Ensure basic Supabase auth works
4. **Verify Network**: Ensure the device has internet access

## Debug Commands

```bash
# Check if Google Play Services is available
adb shell pm list packages | grep google

# View detailed logs
flutter logs

# Check app signing
cd facebook/android && ./gradlew signingReport

# Clean everything
flutter clean && flutter pub get
```

## Final Notes

- Google Sign-In requires Google Play Services
- Test on a physical Android device when possible
- Emulators may not have Google Play Services installed
- The web client ID approach should work for most cases
- Make sure your Supabase project has Google OAuth properly configured

If you continue to have issues, try the web-based OAuth flow as an alternative.