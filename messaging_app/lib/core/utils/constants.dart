/// Shared, non-config constants: storage bucket names, table names,
/// and misc magic values referenced across features. Keeping these in
/// one place avoids typos scattered through repositories.
class SupabaseTables {
  SupabaseTables._();

  static const profiles = 'profiles';
  static const devices = 'devices';
  static const chats = 'chats';
  static const chatMembers = 'chat_members';
  static const messages = 'messages';
  static const messageReads = 'message_reads';
  static const attachments = 'attachments';
  static const groups = 'groups';
  static const groupMembers = 'group_members';
  static const calls = 'calls';
  static const stories = 'stories';
  static const storyViews = 'story_views';
  static const notifications = 'notifications';
  static const privacySettings = 'privacy_settings';
  static const blockedUsers = 'blocked_users';
}

class SupabaseBuckets {
  SupabaseBuckets._();

  static const avatars = 'avatars';
  static const chatMedia = 'chat-media';
  static const stories = 'stories';
  static const voiceNotes = 'voice-notes';
}

class AppDurations {
  AppDurations._();

  static const otpResendCooldown = Duration(seconds: 60);
  static const typingIndicatorTimeout = Duration(seconds: 5);
  static const storyExpiry = Duration(hours: 24);
}
