import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/status_badge.dart';
import '../models/communication_summary.dart';

class CommunicationDetailSheet extends StatelessWidget {
  const CommunicationDetailSheet({
    super.key,
    required this.summary,
    required this.onMarkItemRead,
    required this.onMarkAllRead,
  });

  final CommunicationSummary summary;
  final ValueChanged<String> onMarkItemRead;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Inbox & Notifications',
                          style: theme.textTheme.titleLarge),
                      const SizedBox(height: 2),
                      Text(
                        '${summary.unreadEmails} unread emails • ${summary.unreadMessages} unread messages',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                if (summary.totalUnread > 0)
                  TextButton(
                    onPressed: () {
                      onMarkAllRead();
                      Navigator.pop(context);
                    },
                    child: const Text('Mark all read'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: summary.items.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = summary.items[index];
                  return ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
                    onTap: item.isUnread
                        ? () {
                            onMarkItemRead(item.id);
                            Navigator.pop(context);
                          }
                        : null,
                    leading: CircleAvatar(
                      backgroundColor: AppColors.communicationAccent
                          .withValues(alpha: 0.14),
                      child: Icon(
                        _channelIcon(item.channel),
                        size: 18,
                        color: AppColors.communicationAccent,
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.sender,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: item.isUnread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (item.isPriority)
                          const StatusBadge(
                            label: 'Priority',
                            color: AppColors.warning,
                          ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(item.subject, style: theme.textTheme.labelMedium),
                        Text(
                          item.preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    trailing: Text(
                      item.timestamp,
                      style: theme.textTheme.bodySmall,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _channelIcon(MessageChannel channel) {
    switch (channel) {
      case MessageChannel.email:
        return Icons.mail_outline_rounded;
      case MessageChannel.slack:
        return Icons.tag_rounded;
      case MessageChannel.messages:
        return Icons.chat_bubble_outline_rounded;
    }
  }
}
