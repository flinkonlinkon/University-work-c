import '../entities/app_user.dart';

/// Domain-level contract for authentication. The presentation layer
/// (providers/screens) only ever talks to this interface — concrete
/// Supabase logic lives in [AuthRepositoryImpl] under data/.
abstract class AuthRepository {
  /// Emits the current signed-in [AppUser], or null when signed out.
  /// Backed by Supabase's `onAuthStateChange` + a profile fetch.
  Stream<AppUser?> authStateChanges();

  AppUser? get currentUser;

  Future<void> sendPhoneOtp(String phoneNumber);

  Future<AppUser> verifyPhoneOtp({
    required String phoneNumber,
    required String otp,
  });

  Future<AppUser> signInWithGoogle();

  Future<AppUser> signInWithApple();

  /// Completes onboarding for a brand-new auth user by writing their
  /// `profiles` row (username, display name, avatar).
  Future<AppUser> completeProfile({
    required String username,
    required String displayName,
    String? avatarUrl,
    String? about,
  });

  Future<void> signOut();

  Future<void> deleteAccount();
}
