import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://hztxuukoahwkkpqantyz.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6dHh1dWtvYWh3a2twcWFudHl6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU0MTk1MzMsImV4cCI6MjA4MDk5NTUzM30.j8AOXcSJMr1tU_tLU2FOkxrxXwNIysVVv434NWaqXLo';
  
  // Use the web client ID for Android as well - this is the correct approach for Supabase
  static const String googleClientId = '1096762480836-pk3tggek10mppe4jnfngl25kqvn8876r.apps.googleusercontent.com';
  
  static SupabaseClient get client => Supabase.instance.client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
  
  // Google Sign In with web fallback
  static Future<AuthResponse?> signInWithGoogle() async {
    try {
      // Try native Google Sign-In first
      return await _signInWithGoogleNative();
    } catch (e) {
      // Debug logging - remove in production
      // print('Native Google Sign-In failed: $e');
      // Fallback to web OAuth flow
      try {
        return await _signInWithGoogleWeb();
      } catch (webError) {
        throw Exception('Both native and web Google sign-in failed. Native: $e, Web: $webError');
      }
    }
  }
  
  // Native Google Sign-In method
  static Future<AuthResponse?> _signInWithGoogleNative() async {
    // Try different Google Sign In configurations
    GoogleSignIn? googleSignIn;
    
    // First try with web client ID (recommended for Supabase)
    try {
      googleSignIn = GoogleSignIn(
        clientId: googleClientId,
        scopes: ['email', 'profile'],
      );
    } catch (e) {
      // Fallback to default configuration
      googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );
    }
    
    // Ensure clean state
    await googleSignIn.signOut();
    
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
    if (googleUser == null) {
      return null; // User cancelled the sign-in
    }
    
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final String? accessToken = googleAuth.accessToken;
    final String? idToken = googleAuth.idToken;
    
    if (accessToken == null || idToken == null) {
      throw Exception('Failed to get Google authentication tokens');
    }
    
    // Debug logging - remove in production
    // print('Google Sign-In successful, tokens obtained');
    
    // Use Supabase OAuth with Google tokens
    final AuthResponse response = await client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
    
    // Debug logging - remove in production
    // print('Supabase authentication successful');
    return response;
  }
  
  // Web OAuth fallback method
  static Future<AuthResponse?> _signInWithGoogleWeb() async {
    final bool success = await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'com.example.app://login-callback',
      authScreenLaunchMode: LaunchMode.externalApplication,
    );
    
    if (success) {
      // Wait for the auth state to update
      await Future.delayed(const Duration(seconds: 2));
      return AuthResponse(session: client.auth.currentSession, user: client.auth.currentUser);
    }
    
    return null;
  }
  
  // Email/Password Sign In
  static Future<AuthResponse> signInWithEmail(String email, String password) async {
    try {
      final AuthResponse response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } catch (e) {
      throw Exception('Email sign-in failed: $e');
    }
  }
  
  // Email/Password Sign Up
  static Future<AuthResponse> signUpWithEmail(String email, String password, {
    Map<String, dynamic>? userData,
  }) async {
    try {
      final AuthResponse response = await client.auth.signUp(
        email: email,
        password: password,
        data: userData,
      );
      return response;
    } catch (e) {
      throw Exception('Email sign-up failed: $e');
    }
  }
  
  // Sign Out
  static Future<void> signOut() async {
    try {
      // Sign out from Google as well
      final GoogleSignIn googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
      
      // Sign out from Supabase
      await client.auth.signOut();
    } catch (e) {
      throw Exception('Sign-out failed: $e');
    }
  }
  
  // Get current user
  static User? get currentUser => client.auth.currentUser;
  
  // Check if user is signed in
  static bool get isSignedIn => currentUser != null;
  
  // Listen to auth state changes
  static Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;
}