import 'package:flutter/material.dart';

enum ServicePriority {
  critical(0, 'Urgent'),
  high(1, 'Live'),
  normal(2, 'Normal'),
  low(3, 'Low');

  const ServicePriority(this.rank, this.label);

  final int rank;
  final String label;
}

abstract class DashboardServiceModule extends ChangeNotifier {
  String get id;

  String get title;

  String get categoryLabel;

  IconData get icon;

  Color get accentColor;

  ServicePriority get priority;

  bool get hasTimeSensitiveUpdate;

  String get quickSummary;

  Widget buildCard(BuildContext context);

  void openDetails(BuildContext context);

  Future<void> refresh();
}
