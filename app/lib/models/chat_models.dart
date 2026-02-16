import 'package:flutter/material.dart';

class Message {
  final String id;
  final String text;
  final String time;
  final bool isMine;
  final bool isRead;

  const Message({
    required this.id,
    required this.text,
    required this.time,
    required this.isMine,
    this.isRead = true,
  });

  Message copyWith({bool? isRead}) {
    return Message(
      id: id,
      text: text,
      time: time,
      isMine: isMine,
      isRead: isRead ?? this.isRead,
    );
  }
}

class ChatThread {
  final String id;
  final String name;
  final Color avatarColor;
  final String lastMessage;
  final String lastTime;
  final bool isArchived;
  final int unreadCount;
  final List<Message> messages;

  const ChatThread({
    required this.id,
    required this.name,
    required this.avatarColor,
    required this.lastMessage,
    required this.lastTime,
    this.isArchived = false,
    this.unreadCount = 0,
    required this.messages,
  });

  ChatThread copyWith({
    String? lastMessage,
    String? lastTime,
    int? unreadCount,
    List<Message>? messages,
    bool? isArchived,
  }) {
    return ChatThread(
      id: id,
      name: name,
      avatarColor: avatarColor,
      lastMessage: lastMessage ?? this.lastMessage,
      lastTime: lastTime ?? this.lastTime,
      isArchived: isArchived ?? this.isArchived,
      unreadCount: unreadCount ?? this.unreadCount,
      messages: messages ?? this.messages,
    );
  }

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0].isNotEmpty ? parts[0][0].toUpperCase() : '?';
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}

List<ChatThread> createInitialChatThreads() {
  return [
    ChatThread(
      id: '1',
      name: 'Devon Robinson',
      avatarColor: Colors.blue.shade400,
      lastMessage: "Let's catch up tomorrow.",
      lastTime: '08:00',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm1', text: "Hey, how are you?", time: '07:58', isMine: false, isRead: true),
        Message(id: 'm2', text: "Let's catch up tomorrow.", time: '08:00', isMine: false, isRead: true),
      ],
    ),
    ChatThread(
      id: '2',
      name: 'Zane Barber',
      avatarColor: Colors.teal.shade400,
      lastMessage: 'Sounds good to me!',
      lastTime: '07:45',
      isArchived: false,
      unreadCount: 2,
      messages: const [
        Message(id: 'm3', text: 'Can we reschedule?', time: '07:40', isMine: true, isRead: true),
        Message(id: 'm4', text: 'How about 3pm?', time: '07:42', isMine: false, isRead: false),
        Message(id: 'm5', text: 'Sounds good to me!', time: '07:45', isMine: false, isRead: false),
      ],
    ),
    ChatThread(
      id: '3',
      name: 'Andre James',
      avatarColor: Colors.indigo.shade400,
      lastMessage: 'Thanks for the update.',
      lastTime: '07:30',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm6', text: 'I sent the files.', time: '07:28', isMine: true, isRead: true),
        Message(id: 'm7', text: 'Thanks for the update.', time: '07:30', isMine: false, isRead: true),
      ],
    ),
    ChatThread(
      id: '4',
      name: 'Luboš Volkov',
      avatarColor: Colors.purple.shade400,
      lastMessage: 'See you then.',
      lastTime: '07:15',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm8', text: 'Meeting at 10?', time: '07:10', isMine: false, isRead: true),
        Message(id: 'm9', text: 'See you then.', time: '07:15', isMine: false, isRead: true),
      ],
    ),
    ChatThread(
      id: '5',
      name: 'Gordon Walker',
      avatarColor: Colors.orange.shade400,
      lastMessage: 'Got it, thanks!',
      lastTime: '07:00',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm10', text: 'Here is the link.', time: '06:58', isMine: false, isRead: true),
        Message(id: 'm11', text: 'Got it, thanks!', time: '07:00', isMine: true, isRead: true),
      ],
    ),
    ChatThread(
      id: '6',
      name: 'Roger Jameson',
      avatarColor: Colors.cyan.shade400,
      lastMessage: 'Will do.',
      lastTime: '06:45',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm12', text: 'Please review when you can.', time: '06:40', isMine: false, isRead: true),
        Message(id: 'm13', text: 'Will do.', time: '06:45', isMine: true, isRead: true),
      ],
    ),
    ChatThread(
      id: '7',
      name: 'Kevin Chen',
      avatarColor: Colors.amber.shade700,
      lastMessage: 'Perfect.',
      lastTime: '06:30',
      isArchived: false,
      unreadCount: 0,
      messages: const [
        Message(id: 'm14', text: 'Deal confirmed.', time: '06:28', isMine: true, isRead: true),
        Message(id: 'm15', text: 'Perfect.', time: '06:30', isMine: false, isRead: true),
      ],
    ),
    ChatThread(
      id: '8',
      name: 'Salvatore Roberts',
      avatarColor: Colors.pink.shade400,
      lastMessage: 'Talk later!',
      lastTime: 'Yesterday',
      isArchived: true,
      unreadCount: 0,
      messages: const [
        Message(id: 'm16', text: 'Bye for now.', time: 'Yesterday', isMine: false, isRead: true),
        Message(id: 'm17', text: 'Talk later!', time: 'Yesterday', isMine: true, isRead: true),
      ],
    ),
  ];
}
