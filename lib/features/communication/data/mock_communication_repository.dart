import 'package:indicnode_task/features/communication/models/communication_summary.dart';

class MockCommunicationRepository {
  const MockCommunicationRepository();

  CommunicationSummary fetchSummary() {
    return const CommunicationSummary(
      unreadEmails: 12,
      unreadMessages: 4,
      items: [
        InboxPreviewItem(
          id: 'msg-1',
          sender: 'Hannah Lin',
          subject: 'Q4 Design Review Deck',
          preview: 'Updated the mobile home screen flows before 4 PM sync.',
          timestamp: '8m ago',
          channel: MessageChannel.email,
          isUnread: true,
          isPriority: true,
        ),
        InboxPreviewItem(
          id: 'msg-2',
          sender: '#mobile-platform',
          subject: 'Release 3.4.2 Cut',
          preview: 'CI passed on main — ready for QA sign-off.',
          timestamp: '22m ago',
          channel: MessageChannel.slack,
          isUnread: true,
        ),
        InboxPreviewItem(
          id: 'msg-3',
          sender: 'United Airlines',
          subject: 'Check-in Open: UA 418',
          preview: 'Boarding begins at 5:35 PM • Gate D12.',
          timestamp: '1h ago',
          channel: MessageChannel.email,
          isUnread: true,
          isPriority: true,
        ),
        InboxPreviewItem(
          id: 'msg-4',
          sender: 'Alex Kim',
          subject: 'Coffee near Ferry Building?',
          preview: 'Let me know once you land, I am nearby.',
          timestamp: '2h ago',
          channel: MessageChannel.messages,
          isUnread: false,
        ),
      ],
    );
  }
}
