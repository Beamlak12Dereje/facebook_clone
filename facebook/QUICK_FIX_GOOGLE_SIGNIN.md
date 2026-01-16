# Quick Fix for Google Sign-In Error

## The Problem
You're getting `ApiException: 10` which means the app is not properly registered with Google Cloud Console.

## Quick Solution (5 minutes)

### Step 1: Get Your SHA-1 Fingerprint

**Option A: Use the provided script**
```bash
# Run this in the facebook directory
./get_sha1.ps1
```

**Option B: Use Gradle (recommended)**
```bash
cd facebook/android
./gradlew signingReport
```
Look for the SHA1 under "Variant: debug"

**Option C: Manual method**
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Step 2: Add SHA-1 to Google Cloud Console

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Go to **APIs & Services** > **Credentials**
3. Find your OAuth 2.0 Client ID or create a new one
4. Click **Edit** (pencil icon)
5. Add your SHA-1 fingerprint to **SHA-1 certificate fingerprints**
6. Make sure **Package name** is set to: `com.example.app`
7. Click **Save**

### Step 3: Test Again

```bash
cd facebook
flutter clean
flutter pub get
flutter run
```

## Alternative: Use Web OAuth (Immediate Fix)

If the above doesn't work immediately, you can switch to web-based OAuth:

### Update your login handlers:

Replace the Google sign-in calls in your login and registration pages:

```dart
// Replace this:
final response = await SupabaseService.signInWithGoogle();

// With this:
final success = await SupabaseService.client.auth.signInWithOAuth(
  OAuthProvider.google,
  redirectTo: 'com.example.app://login-callback',
);
```

## Verify Your Setup

### 1. Check Supabase Configuration
- Go to your Supabase Dashboard
- Authentication > Providers > Google
- Ensure it's enabled with your credentials

### 2. Check Google Cloud Console
- Project should have Google+ API enabled
- OAuth consent screen should be configured
- Android OAuth client should have correct package name and SHA-1

### 3. Check Android Configuration
- Package name in `build.gradle.kts`: `com.example.app`
- Deep link in `AndroidManifest.xml`: `com.example.app://login-callback`

## Common Issues

### "Developer Error"
- SHA-1 fingerprint is wrong or missing
- Package name doesn't match

### "Sign-in failed"
- Google Play Services not available (use physical device)
- Network connectivity issues

### "Invalid client"
- OAuth client not configured for Android
- Wrong package name in Google Cloud Console

## Test Environment

- **Recommended**: Use a physical Android device
- **Emulator**: Make sure it has Google Play Services
- **Network**: Ensure internet connectivity

## Debug Commands

```bash
# Check Google Play Services
adb shell pm list packages | grep google

# View logs
flutter logs

# Clean build
flutter clean && flutter pub get && flutter run
```

## If Nothing Works

Use email/password authentication temporarily:
1. Comment out Google sign-in buttons
2. Use only email/password fields
3. Set up Google Sign-In properly later

The email/password authentication should work immediately with your current Supabase setup.