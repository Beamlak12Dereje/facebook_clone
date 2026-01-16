import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServiceWebAuth {
  static const String supabaseUrl = 'https://hztxuukoahwkkpqantyz.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6dHh1dWtvYWh3a2twcWFudHl6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU0MTk1MzMsImV4cCI6MjA4MDk5NTUzM30.j8AOXcSJMr1tU_tLU2FOkxrxXwNIysVVv434NWaqXLo';
  
  static SupabaseClient get client => Supabase.instance.client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
  
  // Google Sign In using web OAuth flow (more reliable)
  static Future<bool> signInWithGoogleWeb() async {
    try {
      final response = await client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'com.example.app://login-callback',
        authScreenLaunchMode: LaunchMode.externalApplication,
      );
      
      return response;
    } catch (e) {
      throw Exception('Google web sign-in failed: $e');
    }
  }
  
  // Handle deep link callback
  static Future<void> handleAuthCallback(String url) async {
    try {
      await client.auth.getSessionFromUrl(Uri.parse(url));
    } catch (e) {
      throw Exception('Auth callback failed: $e');
    }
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