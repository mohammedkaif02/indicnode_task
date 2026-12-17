import 'package:flutter/material.dart';

import '../../../core/services/service_module.dart';
import '../../../core/theme/app_colors.dart';
import 'data/mock_communication_repository.dart';
import 'models/communication_summary.dart';
import 'widgets/communication_card.dart';
import 'widgets/communication_detail_sheet.dart';

class CommunicationModule extends DashboardServiceModule {
  CommunicationModule({
    MockCommunicationRepository? repository,
  }) : _repository = repository ?? const MockCommunicationRepository() {
    _summary = _repository.fetchSummary();
  }

  final MockCommunicationRepository _repository;
  late CommunicationSummary _summary;

  CommunicationSummary get summary => _summary;

  @override
  String get id => 'communication';

  @override
  String get title => 'Communication';

  @override
  String get categoryLabel => 'Inbox';

  @override
  IconData get icon => Icons.mark_email_unread_rounded;

  @override
  Color get accentColor => AppColors.communicationAccent;

  @override
  ServicePriority get priority => _summary.hasPriorityUnread
      ? ServicePriority.normal
      : ServicePriority.low;

  @override
  bool get hasTimeSensitiveUpdate => false;

  @override
  String get quickSummary =>
      '${_summary.totalUnread} unread (${_summary.unreadEmails} emails, ${_summary.unreadMessages} messages)';

  void markItemRead(String itemId) {
    final updated = _summary.items.map((item) {
      if (item.id == itemId && item.isUnread) {
        return item.copyWith(isUnread: false);
      }
      return item;
    }).toList();

    final target = _summary.items.where((i) => i.id == itemId).firstOrNull;
    if (target == null || !target.isUnread) return;

    final isEmail = target.channel == MessageChannel.email;
    _summary = _summary.copyWith(
      unreadEmails:
          isEmail ? (_summary.unreadEmails - 1).clamp(0, 999) : null,
      unreadMessages:
          !isEmail ? (_summary.unreadMessages - 1).clamp(0, 999) : null,
      items: updated,
    );
    notifyListeners();
  }

  void markAllRead() {
    _summary = _summary.copyWith(
      unreadEmails: 0,
      unreadMessages: 0,
      items: _summary.items.map((i) => i.copyWith(isUnread: false)).toList(),
    );
    notifyListeners();
  }

  @override
  Future<void> refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _summary = _repository.fetchSummary();
    notifyListeners();
  }

  @override
  Widget buildCard(BuildContext context) {
    return CommunicationCard(
      summary: _summary,
      onTap: () => openDetails(context),
    );
  }

  @override
  void openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => CommunicationDetailSheet(
        summary: _summary,
        onMarkItemRead: markItemRead,
        onMarkAllRead: markAllRead,
      ),
    );
  }
}
