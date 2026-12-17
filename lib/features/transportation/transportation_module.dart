import 'package:flutter/material.dart';
import 'package:indicnode_task/core/services/service_module.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/features/transportation/data/mock_transportation_repository.dart';
import 'package:indicnode_task/features/transportation/models/ride_update.dart';
import 'package:indicnode_task/features/transportation/widgets/transportation_card.dart';
import 'package:indicnode_task/features/transportation/widgets/transportation_detail_sheet.dart';

class TransportationModule extends DashboardServiceModule {
  TransportationModule({MockTransportationRepository? repository})
    : _repository = repository ?? const MockTransportationRepository() {
    _ride = _repository.fetchCurrentRide();
  }

  final MockTransportationRepository _repository;
  late RideUpdate _ride;

  RideUpdate get ride => _ride;

  @override
  String get id => 'transportation';

  @override
  String get title => 'Transportation';

  @override
  String get categoryLabel => 'Transit';

  @override
  IconData get icon => Icons.directions_car_filled_rounded;

  @override
  Color get accentColor => AppColors.transportationAccent;

  @override
  ServicePriority get priority =>
      _ride.isActive ? ServicePriority.high : ServicePriority.normal;

  @override
  bool get hasTimeSensitiveUpdate => _ride.isActive;

  @override
  String get quickSummary =>
      '${_ride.provider} ${_ride.statusLabel} • ${_ride.dropoffAddress}';

  void advanceRideSimulation() {
    if (_ride.status == RideStatus.arriving) {
      _ride = _ride.copyWith(
        status: RideStatus.enRoute,
        etaMinutes: 18,
        progress: 0.45,
      );
    } else if (_ride.status == RideStatus.enRoute) {
      _ride = _ride.copyWith(
        status: RideStatus.arriving,
        etaMinutes: 3,
        progress: 0.72,
      );
    }
    notifyListeners();
  }

  @override
  Future<void> refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _ride = _repository.fetchCurrentRide();
    notifyListeners();
  }

  @override
  Widget buildCard(BuildContext context) {
    return TransportationCard(ride: _ride, onTap: () => openDetails(context));
  }

  @override
  void openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => TransportationDetailSheet(module: this),
    );
  }
}
