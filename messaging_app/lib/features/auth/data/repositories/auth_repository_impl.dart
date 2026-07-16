import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  AppUser _mapProfile(Map<String, dynamic> json, {required String phone}) {
    return AppUser(
      id: json['id'] as String,
      phone: phone,
      email: json['email'] as String?,
      username: (json['username'] as String?) ?? '',
      displayName: (json['display_name'] as String?) ?? '',
      avatarUrl: json['avatar_url'] as String?,
      about: json['about'] as String?,
      isOnline: (json['is_online'] as bool?) ?? false,
      lastSeen: json['last_seen'] != null ? DateTime.parse(json['last_seen'] as String) : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  @override
  AppUser? get currentUser => null; // Hydrated via authStateChanges in providers.

  @override
  Stream<AppUser?> authStateChanges() async* {
    await for (final state in _remote.authStateChanges) {
      final authUser = state.session?.user;
      if (authUser == null) {
        yield null;
        continue;
      }
      final profile = await _remote.fetchProfile(authUser.id);
      if (profile == null) {
        // Signed in but hasn't completed profile setup yet.
        yield AppUser(
          id: authUser.id,
          phone: authUser.phone ?? '',
          username: '',
          displayName: '',
          isOnline: true,
          createdAt: DateTime.now(),
        );
      } else {
        yield _mapProfile(profile, phone: authUser.phone ?? '');
      }
    }
  }

  @override
  Future<void> sendPhoneOtp(String phoneNumber) => _remote.sendPhoneOtp(phoneNumber);

  @override
  Future<AppUser> verifyPhoneOtp({required String phoneNumber, required String otp}) async {
    final response = await _remote.verifyPhoneOtp(phoneNumber: phoneNumber, otp: otp);
    final authUser = response.user;
    if (authUser == null) {
      throw StateError('OTP verification did not return a user.');
    }
    final profile = await _remote.fetchProfile(authUser.id);
    if (profile == null) {
      return AppUser(
        id: authUser.id,
        phone: authUser.phone ?? phoneNumber,
        username: '',
        displayName: '',
        isOnline: true,
        createdAt: DateTime.now(),
      );
    }
    return _mapProfile(profile, phone: authUser.phone ?? phoneNumber);
  }

  @override
  Future<AppUser> signInWithGoogle() {
    // Actual Google Sign-In token retrieval (google_sign_in package)
    // happens in the presentation layer / a platform service, then the
    // resulting idToken is passed in here. Left as a hook for Phase 2
    // wiring so this file has no direct platform dependency.
    throw UnimplementedError(
      'Wire google_sign_in in the presentation layer, then call '
      'AuthRemoteDataSource.signInWithGoogleIdToken with the token.',
    );
  }

  @override
  Future<AppUser> signInWithApple() {
    throw UnimplementedError(
      'Wire sign_in_with_apple in the presentation layer, then call '
      'AuthRemoteDataSource.signInWithAppleIdToken with the token.',
    );
  }

  @override
  Future<AppUser> completeProfile({
    required String username,
    required String displayName,
    String? avatarUrl,
    String? about,
  }) async {
    final authUser = _remote.currentAuthUser;
    if (authUser == null) {
      throw StateError('No authenticated user to complete a profile for.');
    }

    final taken = await _remote.isUsernameTaken(username);
    if (taken) {
      throw StateError('Username "$username" is already taken.');
    }

    final result = await _remote.upsertProfile({
      'id': authUser.id,
      'username': username,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'about': about,
      'is_online': true,
    });

    return _mapProfile(result, phone: authUser.phone ?? '');
  }

  @override
  Future<void> signOut() => _remote.signOut();

  @override
  Future<void> deleteAccount() => _remote.deleteAccount();
}
