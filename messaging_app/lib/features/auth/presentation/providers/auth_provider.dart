import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/supabase_config.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(SupabaseConfig.client);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
});

/// The single source of truth for "who is signed in right now". The
/// router's redirect logic and every gated screen watch this.
final authStateProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

/// Derived, synchronous-friendly view of whether the user is signed in
/// and, separately, whether they still need to finish profile setup.
enum AuthStatus { loading, signedOut, needsProfile, signedIn }

final authStatusProvider = Provider<AuthStatus>((ref) {
  final state = ref.watch(authStateProvider);
  return state.when(
    data: (user) {
      if (user == null) return AuthStatus.signedOut;
      if (!user.hasProfile) return AuthStatus.needsProfile;
      return AuthStatus.signedIn;
    },
    loading: () => AuthStatus.loading,
    error: (_, __) => AuthStatus.signedOut,
  );
});

/// Controller for the phone OTP login flow (send code / verify code),
/// exposed separately from the passive [authStateProvider] stream so
/// screens can show per-action loading/error state.
class PhoneAuthController extends StateNotifier<AsyncValue<void>> {
  PhoneAuthController(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<void> sendOtp(String phoneNumber) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.sendPhoneOtp(phoneNumber));
  }

  Future<AppUser?> verifyOtp({required String phoneNumber, required String otp}) async {
    state = const AsyncLoading();
    AppUser? user;
    state = await AsyncValue.guard(() async {
      user = await _repository.verifyPhoneOtp(phoneNumber: phoneNumber, otp: otp);
    });
    return user;
  }
}

final phoneAuthControllerProvider =
    StateNotifierProvider<PhoneAuthController, AsyncValue<void>>((ref) {
  return PhoneAuthController(ref.watch(authRepositoryProvider));
});

class ProfileSetupController extends StateNotifier<AsyncValue<void>> {
  ProfileSetupController(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<AppUser?> submit({
    required String username,
    required String displayName,
    String? avatarUrl,
    String? about,
  }) async {
    state = const AsyncLoading();
    AppUser? user;
    state = await AsyncValue.guard(() async {
      user = await _repository.completeProfile(
        username: username,
        displayName: displayName,
        avatarUrl: avatarUrl,
        about: about,
      );
    });
    return user;
  }
}

final profileSetupControllerProvider =
    StateNotifierProvider<ProfileSetupController, AsyncValue<void>>((ref) {
  return ProfileSetupController(ref.watch(authRepositoryProvider));
});
