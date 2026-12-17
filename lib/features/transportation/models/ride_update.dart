import 'package:flutter/foundation.dart';

enum RideStatus {
  arriving,
  enRoute,
  scheduled,
  completed,
}

@immutable
class RecentTrip {
  const RecentTrip({
    required this.provider,
    required this.destination,
    required this.dateLabel,
    required this.fare,
    required this.statusLabel,
  });

  final String provider;
  final String destination;
  final String dateLabel;
  final String fare;
  final String statusLabel;
}

@immutable
class RideUpdate {
  const RideUpdate({
    required this.provider,
    required this.serviceTier,
    required this.status,
    required this.etaMinutes,
    required this.driverName,
    required this.driverRating,
    required this.vehicleInfo,
    required this.licensePlate,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.estimatedFare,
    required this.progress,
    required this.recentTrips,
  });

  final String provider;
  final String serviceTier;
  final RideStatus status;
  final int etaMinutes;
  final String driverName;
  final double driverRating;
  final String vehicleInfo;
  final String licensePlate;
  final String pickupAddress;
  final String dropoffAddress;
  final String estimatedFare;
  final double progress;
  final List<RecentTrip> recentTrips;

  bool get isActive =>
      status == RideStatus.arriving || status == RideStatus.enRoute;

  String get statusLabel {
    switch (status) {
      case RideStatus.arriving:
        return '$etaMinutes min away';
      case RideStatus.enRoute:
        return '$etaMinutes min left';
      case RideStatus.scheduled:
        return 'In $etaMinutes min';
      case RideStatus.completed:
        return 'Completed';
    }
  }

  RideUpdate copyWith({
    RideStatus? status,
    int? etaMinutes,
    double? progress,
  }) {
    return RideUpdate(
      provider: provider,
      serviceTier: serviceTier,
      status: status ?? this.status,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      driverName: driverName,
      driverRating: driverRating,
      vehicleInfo: vehicleInfo,
      licensePlate: licensePlate,
      pickupAddress: pickupAddress,
      dropoffAddress: dropoffAddress,
      estimatedFare: estimatedFare,
      progress: progress ?? this.progress,
      recentTrips: recentTrips,
    );
  }
}
