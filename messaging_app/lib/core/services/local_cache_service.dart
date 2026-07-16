import 'package:hive_flutter/hive_flutter.dart';

/// Local, unencrypted cache for anything that benefits from offline
/// availability: cached messages, chat metadata, a queue of messages
/// waiting to be synced once connectivity returns.
///
/// Boxes are opened lazily and kept open for the app's lifetime; call
/// [init] once in `main.dart` before `runApp`.
class LocalCacheService {
  LocalCacheService._();
  static final LocalCacheService instance = LocalCacheService._();

  static const String chatsBox = 'chats_box';
  static const String messagesBox = 'messages_box';
  static const String outboxBox = 'outbox_box'; // queued/unsent messages
  static const String profilesBox = 'profiles_box';

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await Hive.initFlutter();

    await Future.wait([
      Hive.openBox(chatsBox),
      Hive.openBox(messagesBox),
      Hive.openBox(outboxBox),
      Hive.openBox(profilesBox),
    ]);

    _initialized = true;
  }

  Box box(String name) => Hive.box(name);

  /// Queues a message payload (already JSON-encodable) for retry once
  /// the device is back online. Keyed by a client-generated local id so
  /// it can be reconciled once the server ack arrives.
  Future<void> enqueueOutboxMessage(String localId, Map<String, dynamic> payload) {
    return box(outboxBox).put(localId, payload);
  }

  Future<void> removeFromOutbox(String localId) => box(outboxBox).delete(localId);

  Map<dynamic, dynamic> get pendingOutbox => box(outboxBox).toMap();

  Future<void> clearAll() async {
    await Future.wait([
      box(chatsBox).clear(),
      box(messagesBox).clear(),
      box(outboxBox).clear(),
      box(profilesBox).clear(),
    ]);
  }
}
