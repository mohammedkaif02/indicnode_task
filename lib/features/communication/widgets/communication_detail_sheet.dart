import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/dashboard_bottom_sheet.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/communication/communication_module.dart';
import 'package:indicnode_task/features/communication/models/communication_summary.dart';

class CommunicationDetailSheet extends StatelessWidget {
  const CommunicationDetailSheet({super.key, required this.module});

  final CommunicationModule module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: module,
      builder: (context, _) {
        final summary = module.summary;

        return DashboardBottomSheet(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Inbox & Notifications',
                          style: theme.textTheme.titleLarge,
                        ),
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
                      onPressed: module.markAllRead,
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
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xxs,
                      ),
                      onTap: item.isUnread
                          ? () => module.markItemRead(item.id)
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
                          if (item.isPriority && item.isUnread)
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
                          Text(
                            item.subject,
                            style: theme.textTheme.labelMedium,
                          ),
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
        );
      },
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
