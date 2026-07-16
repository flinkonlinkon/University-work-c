import 'package:flutter/material.dart';

/// Phase 1 placeholder. Phase 3 replaces the body with a paginated
/// message list (Supabase Realtime stream), a composer bar (text +
/// attachments + voice), typing indicator, and read-receipt ticks.
class ChatConversationScreen extends StatelessWidget {
  const ChatConversationScreen({super.key, required this.chatId});

  final String chatId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chat $chatId')),
      body: Center(
        child: Text(
          'Conversation view for "$chatId" — wired up in Phase 3.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
