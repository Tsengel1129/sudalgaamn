import 'package:flutter/material.dart';
import 'package:app/models/chat_models.dart';
import 'package:app/pages/chat/chat_detail_page.dart';

enum _ChatFilter { all, unread, archived }

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  static const Color primaryYellow = Color(0xFFFFC107);

  late List<ChatThread> _threads;
  _ChatFilter _filter = _ChatFilter.all;

  @override
  void initState() {
    super.initState();
    _threads = createInitialChatThreads();
  }

  List<ChatThread> get _filteredThreads {
    switch (_filter) {
      case _ChatFilter.all:
        return _threads.where((t) => !t.isArchived).toList();
      case _ChatFilter.unread:
        return _threads.where((t) => !t.isArchived && t.unreadCount > 0).toList();
      case _ChatFilter.archived:
        return _threads.where((t) => t.isArchived).toList();
    }
  }

  int get _unreadBadgeCount =>
      _threads.where((t) => !t.isArchived && t.unreadCount > 0).fold(0, (sum, t) => sum + t.unreadCount);

  void _onThreadUpdated(ChatThread updated) {
    setState(() {
      final i = _threads.indexWhere((t) => t.id == updated.id);
      if (i >= 0) _threads[i] = updated;
    });
  }

  void _openThread(ChatThread thread) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => ChatDetailPage(
          thread: thread,
          onThreadUpdated: _onThreadUpdated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredThreads;
    final unreadCount = _unreadBadgeCount;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Row(
                children: [
                  Text(
                    'Chat',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade800,
                        ),
                  ),
                  const Spacer(),
                  Material(
                    color: primaryYellow,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: () {},
                      customBorder: const CircleBorder(),
                      child: const Padding(
                        padding: EdgeInsets.all(10),
                        child: Icon(Icons.add, color: Colors.black87, size: 24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    selected: _filter == _ChatFilter.all,
                    onTap: () => setState(() => _filter = _ChatFilter.all),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Unread',
                    selected: _filter == _ChatFilter.unread,
                    badge: unreadCount > 0 ? unreadCount.toString() : null,
                    onTap: () => setState(() => _filter = _ChatFilter.unread),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Archived',
                    selected: _filter == _ChatFilter.archived,
                    onTap: () => setState(() => _filter = _ChatFilter.archived),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filtered.length,
                separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.shade200),
                itemBuilder: (context, i) {
                  final thread = filtered[i];
                  return _ChatListTile(
                    thread: thread,
                    onTap: () => _openThread(thread),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final String? badge;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const yellow = Color(0xFFFFC107);
    return Material(
      color: selected ? Colors.white : Colors.grey.shade100,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? Colors.grey.shade300 : Colors.transparent,
              width: 1,
            ),
            boxShadow: selected ? [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 2, offset: const Offset(0, 1))] : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.grey.shade800 : Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
              if (badge != null) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: yellow,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatListTile extends StatelessWidget {
  final ChatThread thread;
  final VoidCallback onTap;

  const _ChatListTile({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const yellow = Color(0xFFFFC107);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: thread.avatarColor,
              child: Text(
                thread.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    thread.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.grey.shade800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (thread.unreadCount > 0) ...[
                        Icon(Icons.check_circle, size: 14, color: yellow),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          thread.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  thread.lastTime,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
                if (thread.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: yellow,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${thread.unreadCount}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
