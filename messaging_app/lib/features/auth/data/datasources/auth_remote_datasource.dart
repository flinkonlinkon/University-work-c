import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/constants.dart';

/// Raw Supabase calls for authentication and the `profiles` table.
/// No domain mapping happens here — that's [AuthRepositoryImpl]'s job.
/// Keeping this separate means swapping backends later only touches
/// this file plus the repository impl.
class AuthRemoteDataSource {
  AuthRemoteDataSource(this._client);

  final SupabaseClient _client;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  User? get currentAuthUser => _client.auth.currentUser;

  Future<void> sendPhoneOtp(String phoneNumber) {
    return _client.auth.signInWithOtp(phone: phoneNumber);
  }

  Future<AuthResponse> verifyPhoneOtp({
    required String phoneNumber,
    required String otp,
  }) {
    return _client.auth.verifyOTP(
      type: OtpType.sms,
      phone: phoneNumber,
      token: otp,
    );
  }

  Future<AuthResponse> signInWithGoogleIdToken({
    required String idToken,
    String? accessToken,
  }) {
    return _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
  }

  Future<AuthResponse> signInWithAppleIdToken({
    required String idToken,
    String? rawNonce,
  }) {
    return _client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );
  }

  Future<Map<String, dynamic>?> fetchProfile(String userId) async {
    final result = await _client
        .from(SupabaseTables.profiles)
        .select()
        .eq('id', userId)
        .maybeSingle();
    return result;
  }

  Future<Map<String, dynamic>> upsertProfile(Map<String, dynamic> data) async {
    final result = await _client
        .from(SupabaseTables.profiles)
        .upsert(data)
        .select()
        .single();
    return result;
  }

  Future<bool> isUsernameTaken(String username) async {
    final result = await _client
        .from(SupabaseTables.profiles)
        .select('id')
        .eq('username', username)
        .maybeSingle();
    return result != null;
  }

  Future<void> signOut() => _client.auth.signOut();

  /// Deleting the auth.users row itself requires the service role key
  /// and must happen server-side. This calls a Postgres/Edge Function
  /// (`delete_account`) that cascades through the app's tables and
  /// then removes the auth user.
  Future<void> deleteAccount() async {
    await _client.functions.invoke('delete_account');
  }
}
