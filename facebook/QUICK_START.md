# 🚀 Quick Start Guide

## Run the App Now

```bash
flutter run
```

The app will run! Email/password authentication works immediately.

## Fix Google Sign-In (5 minutes)

### 1️⃣ Get SHA-1
```bash
cd android
./gradlew signingReport
```
Copy the SHA1 value.

### 2️⃣ Add to Google Cloud Console
1. Go to [console.cloud.google.com](https://console.cloud.google.com/)
2. APIs & Services → Credentials → Create OAuth Client ID
3. Type: **Android**
4. Package: `com.example.app`
5. SHA-1: [paste from step 1]

### 3️⃣ Enable in Supabase
1. Go to [supabase.com/dashboard](https://supabase.com/dashboard)
2. Authentication → Providers → Google
3. Enable and add your credentials
4. Redirect URL: `com.example.app://login-callback`

### 4️⃣ Test
```bash
flutter run
```

## What Works Right Now

✅ Email/Password login  
✅ Email/Password signup  
✅ Session persistence  
✅ Sign out  
⚠️ Google Sign-In (needs SHA-1 setup)

## Test Accounts

Create test accounts using the signup screen with any email/password.

## Need Help?

- `SETUP_COMPLETE.md` - Full setup guide
- `GOOGLE_SIGNIN_TROUBLESHOOTING.md` - Detailed troubleshooting
- `QUICK_FIX_GOOGLE_SIGNIN.md` - Quick fixes

That's it! 🎉
