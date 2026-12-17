import '../models/ride_update.dart';

class MockTransportationRepository {
  const MockTransportationRepository();

  RideUpdate fetchCurrentRide() {
    return const RideUpdate(
      provider: 'Uber',
      serviceTier: 'Uber Comfort',
      status: RideStatus.arriving,
      etaMinutes: 3,
      driverName: 'Marcus Vance',
      driverRating: 4.94,
      vehicleInfo: 'Midnight Silver Tesla Model 3',
      licensePlate: '7TRK 492',
      pickupAddress: '450 Market St, Lobby',
      dropoffAddress: 'SFO Terminal 2 Departures',
      estimatedFare: '\$34.50',
      progress: 0.72,
      recentTrips: [
        RecentTrip(
          provider: 'Lyft',
          destination: 'Ferry Building Marketplace',
          dateLabel: 'Yesterday, 6:15 PM',
          fare: '\$16.20',
          statusLabel: 'Completed',
        ),
        RecentTrip(
          provider: 'Uber',
          destination: 'Civic Center Station',
          dateLabel: 'Dec 15, 8:40 AM',
          fare: '\$12.80',
          statusLabel: 'Completed',
        ),
      ],
    );
  }
}
