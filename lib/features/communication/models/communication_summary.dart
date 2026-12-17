import 'package:flutter/foundation.dart';

enum MessageChannel {
  email('Email'),
  slack('Slack'),
  messages('Messages');

  const MessageChannel(this.label);
  final String label;
}

@immutable
class InboxPreviewItem {
  const InboxPreviewItem({
    required this.id,
    required this.sender,
    required this.subject,
    required this.preview,
    required this.timestamp,
    required this.channel,
    required this.isUnread,
    this.isPriority = false,
  });

  final String id;
  final String sender;
  final String subject;
  final String preview;
  final String timestamp;
  final MessageChannel channel;
  final bool isUnread;
  final bool isPriority;

  InboxPreviewItem copyWith({bool? isUnread}) {
    return InboxPreviewItem(
      id: id,
      sender: sender,
      subject: subject,
      preview: preview,
      timestamp: timestamp,
      channel: channel,
      isUnread: isUnread ?? this.isUnread,
      isPriority: isPriority,
    );
  }
}

@immutable
class CommunicationSummary {
  const CommunicationSummary({
    required this.unreadEmails,
    required this.unreadMessages,
    required this.items,
  });

  final int unreadEmails;
  final int unreadMessages;
  final List<InboxPreviewItem> items;

  int get totalUnread => unreadEmails + unreadMessages;

  bool get hasPriorityUnread =>
      items.any((item) => item.isUnread && item.isPriority);

  CommunicationSummary copyWith({
    int? unreadEmails,
    int? unreadMessages,
    List<InboxPreviewItem>? items,
  }) {
    return CommunicationSummary(
      unreadEmails: unreadEmails ?? this.unreadEmails,
      unreadMessages: unreadMessages ?? this.unreadMessages,
      items: items ?? this.items,
    );
  }
}
