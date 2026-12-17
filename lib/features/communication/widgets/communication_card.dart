import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/service_card.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/communication/models/communication_summary.dart';

class CommunicationCard extends StatelessWidget {
  const CommunicationCard({
    super.key,
    required this.summary,
    required this.onTap,
  });

  final CommunicationSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final previewItems = summary.items.take(2).toList();

    return ServiceCard(
      title: 'Communication',
      subtitle:
          '${summary.unreadEmails} emails • ${summary.unreadMessages} messages',
      icon: Icons.mark_email_unread_rounded,
      accentColor: AppColors.communicationAccent,
      onTap: onTap,
      semanticLabel:
          'Communication: ${summary.totalUnread} unread notifications, tap to view inbox',
      badge: StatusBadge(
        label: summary.totalUnread > 0
            ? '${summary.totalUnread} Unread'
            : 'All Caught Up',
        color: summary.totalUnread > 0
            ? AppColors.communicationAccent
            : AppColors.success,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < previewItems.length; i++) ...[
            _PreviewRow(item: previewItems[i]),
            if (i < previewItems.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Divider(),
              ),
          ],
          if (summary.items.length > 2) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              '+${summary.items.length - 2} more updates in inbox',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.communicationAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PreviewRow extends StatelessWidget {
  const _PreviewRow({required this.item});

  final InboxPreviewItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.isUnread
                  ? AppColors.communicationAccent
                  : Colors.transparent,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.sender,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: item.isUnread
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '${item.channel.label} • ${item.timestamp}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${item.subject} — ${item.preview}',
                style: theme.textTheme.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
