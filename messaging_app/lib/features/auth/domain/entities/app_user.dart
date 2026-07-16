import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

/// Domain-level representation of the signed-in user, mapped from the
/// `profiles` table row. Kept separate from the Supabase `User` object
/// so the rest of the app never depends on the backend SDK directly.
@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String phone,
    String? email,
    required String username,
    required String displayName,
    String? avatarUrl,
    String? about,
    required bool isOnline,
    DateTime? lastSeen,
    required DateTime createdAt,
  }) = _AppUser;

  const AppUser._();

  factory AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

  bool get hasProfile => username.isNotEmpty && displayName.isNotEmpty;
}
