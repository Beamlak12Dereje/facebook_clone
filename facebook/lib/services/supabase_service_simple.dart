import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Simplified Supabase service without Google Services dependency
class SupabaseServiceSimple {
  static const String supabaseUrl = 'https://hztxuukoahwkkpqantyz.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6dHh1dWtvYWh3a2twcWFudHl6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU0MTk1MzMsImV4cCI6MjA4MDk5NTUzM30.j8AOXcSJMr1tU_tLU2FOkxrxXwNIysVVv434NWaqXLo';
  
  static const String googleWebClientId = '1096762480836-pk3tggek10mppe4jnfngl25kqvn8876r.apps.googleusercontent.com';
  
  static SupabaseClient get client => Supabase.instance.client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
  
  /// Google Sign In using native plugin with web client ID
  /// This approach works without google-services.json
  static Future<AuthResponse?> signInWithGoogle() async {
    try {
      // Initialize Google Sign In with web client ID
      final googleSignIn = GoogleSignIn(
        clientId: googleWebClientId,
        scopes: ['email', 'profile', 'openid'],
      );
      
      // Sign out first to ensure clean state
      await googleSignIn.signOut();
      
      // Trigger Google Sign In flow
      final googleUser = await googleSignIn.signIn();
      
      if (googleUser == null) {
        // User cancelled the sign-in
        return null;
      }
      
      // Get authentication tokens
      final googleAuth = await googleUser.authentication;
      
      if (googleAuth.idToken == null) {
        throw Exception('No ID Token received from Google');
      }
      
      // Sign in to Supabase with Google ID token
      final response = await client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );
      
      return response;
    } catch (e) {
      throw Exception('Google sign-in failed: $e');
    }
  }
  
  /// Email/Password Sign In
  static Future<AuthResponse> signInWithEmail(String email, String password) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return response;
    } catch (e) {
      throw Exception('Email sign-in failed: $e');
    }
  }
  
  /// Email/Password Sign Up
  static Future<AuthResponse> signUpWithEmail(
    String email,
    String password, {
    Map<String, dynamic>? userData,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: userData,
      );
      return response;
    } catch (e) {
      throw Exception('Email sign-up failed: $e');
    }
  }
  
  /// Sign Out
  static Future<void> signOut() async {
    try {
      // Sign out from Google
      final googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
      
      // Sign out from Supabase
      await client.auth.signOut();
    } catch (e) {
      throw Exception('Sign-out failed: $e');
    }
  }
  
  /// Get current user
  static User? get currentUser => client.auth.currentUser;
  
  /// Check if user is signed in
  static bool get isSignedIn => currentUser != null;
  
  /// Listen to auth state changes
  static Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;
}
