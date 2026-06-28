import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../data/route_data.dart';
import '../models/bus_info.dart';
import '../theme/app_colors.dart';

class LiveBusLocationScreen extends StatelessWidget {
  final BusInfo bus;

  const LiveBusLocationScreen({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    final routeInfo = RouteData.routes[bus.id] ?? {};
    final stops = List<Map<String, dynamic>>.from(routeInfo['stops'] ?? []);
    final frequency = routeInfo['frequency'] ?? 'Not available';
    final hours = routeInfo['hours'] ?? 'Not available';

    return StreamBuilder<DatabaseEvent>(
      stream: FirebaseDatabase.instance.ref(bus.id).onValue,
      builder: (context, snapshot) {
        double? latitude;
        double? longitude;
        String lastUpdated = bus.lastUpdated;
        String status = bus.status;

        if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
          final data = Map<String, dynamic>.from(
            snapshot.data!.snapshot.value as Map,
          );

          latitude = (data['latitude'] as num?)?.toDouble();
          longitude = (data['longitude'] as num?)?.toDouble();
          lastUpdated = data['lastUpdated']?.toString() ?? bus.lastUpdated;
          status = data['status']?.toString() ?? bus.status;
        }

        int currentIndex = 0;

        if (latitude != null && longitude != null) {
          double shortestDistance = double.infinity;

          for (int i = 0; i < stops.length; i++) {
            final stop = stops[i];

            final stopLat = stop['lat'];
            final stopLng = stop['lng'];

            final distance =
                (latitude - stopLat) * (latitude - stopLat) +
                (longitude - stopLng) * (longitude - stopLng);

            if (distance < shortestDistance) {
              shortestDistance = distance;
              currentIndex = i;
            }
          }
        }

        final nextIndex =
            currentIndex < stops.length - 1
                ? currentIndex + 1
                : currentIndex;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.primaryPink,
            foregroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Route Details',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bus.id,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  routeInfo['name'] ?? bus.route,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Total Stops: ${stops.length}',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Live GPS Data',
                        style: TextStyle(
                          color: AppColors.primaryPink,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Latitude: ${latitude?.toStringAsFixed(6) ?? "Waiting..."}',
                      ),
                      Text(
                        'Longitude: ${longitude?.toStringAsFixed(6) ?? "Waiting..."}',
                      ),
                      Text('Last Updated: $lastUpdated'),
                      Text('Status: $status'),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: stops.length,
                  itemBuilder: (context, index) {
                    final isCurrent = index == currentIndex;
                    final isNext = index == nextIndex && index != currentIndex;
                    final isLast = index == stops.length - 1;

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? AppColors.primaryPink
                                    : Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isCurrent || isNext
                                      ? AppColors.primaryPink
                                      : Colors.grey,
                                  width: 3,
                                ),
                              ),
                              child: Icon(
                                isCurrent
                                    ? Icons.directions_bus
                                    : Icons.circle,
                                size: isCurrent ? 18 : 10,
                                color: isCurrent
                                    ? Colors.white
                                    : isNext
                                        ? AppColors.primaryPink
                                        : Colors.grey,
                              ),
                            ),
                            if (!isLast)
                              Container(
                                width: 3,
                                height: 58,
                                color: index < currentIndex
                                    ? AppColors.primaryPink
                                    : Colors.grey.shade400,
                              ),
                          ],
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stops[index]['name'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                if (isCurrent)
                                  const Text(
                                    'Current Location',
                                    style: TextStyle(
                                      color: AppColors.primaryPink,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                else if (isNext)
                                  const Text(
                                    'Next Stop',
                                    style: TextStyle(
                                      color: AppColors.primaryPink,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                                else if (isLast)
                                  const Text(
                                    'Final Stop',
                                    style: TextStyle(
                                      color: AppColors.textMuted,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.alt_route,
                          color: AppColors.primaryPink,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Direction',
                              style: TextStyle(
                                color: AppColors.primaryPink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              routeInfo['name'] ?? bus.route,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Center(
                  child: Text(
                    '$frequency • $hours',
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }
}