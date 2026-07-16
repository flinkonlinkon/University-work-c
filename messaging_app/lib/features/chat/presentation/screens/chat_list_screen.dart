import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/responsive_layout.dart';

/// Phase 1 scaffold: shows the responsive shell (sidebar + content +
/// optional detail pane) with placeholder data so the layout, theming,
/// and navigation can be reviewed before Phase 3 wires in real
/// Supabase Realtime chat data.
class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveLayout(
      mobile: (_) => _MobileChatList(onOpenSettings: () => RouteNames.goToSettings(context)),
      tablet: (_) => AdaptiveShell(
        sidebar: _ChatSidebar(onOpenSettings: () => RouteNames.goToSettings(context)),
        content: const _EmptyConversationPlaceholder(),
      ),
      desktop: (_) => AdaptiveShell(
        sidebar: _ChatSidebar(onOpenSettings: () => RouteNames.goToSettings(context)),
        content: const _EmptyConversationPlaceholder(),
        detail: const _DetailPanelPlaceholder(),
      ),
    );
  }
}

class _MobileChatList extends StatelessWidget {
  const _MobileChatList({required this.onOpenSettings});
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(onPressed: onOpenSettings, icon: const Icon(Icons.settings_outlined)),
        ],
      ),
      body: const _ChatListBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_comment_rounded, color: Colors.white),
      ),
    );
  }
}

class _ChatSidebar extends StatelessWidget {
  const _ChatSidebar({required this.onOpenSettings});
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(onPressed: onOpenSettings, icon: const Icon(Icons.settings_outlined)),
        ],
      ),
      body: const _ChatListBody(),
    );
  }
}

class _ChatListBody extends StatelessWidget {
  const _ChatListBody();

  @override
  Widget build(BuildContext context) {
    // Placeholder rows — Phase 3 replaces this with a Riverpod-backed,
    // paginated stream of the user's chats ordered by last message.
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(height: 2),
      itemBuilder: (context, index) {
        return ListTile(
          onTap: () => RouteNames.goToChatConversation(context, chatId: 'demo-$index'),
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withValues(alpha: 0.15),
            child: Text('${index + 1}', style: const TextStyle(color: AppColors.primary)),
          ),
          title: Text('Contact ${index + 1}', style: Theme.of(context).textTheme.titleMedium),
          subtitle: const Text('Tap to open conversation'),
          trailing: Text('9:4${index}', style: Theme.of(context).textTheme.bodySmall),
        );
      },
    );
  }
}

class _EmptyConversationPlaceholder extends StatelessWidget {
  const _EmptyConversationPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.chat_bubble_outline_rounded,
              size: 48, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 16),
          Text('Select a chat to start messaging', style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DetailPanelPlaceholder extends StatelessWidget {
  const _DetailPanelPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Info panel', style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
