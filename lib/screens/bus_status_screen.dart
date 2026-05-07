import 'package:flutter/material.dart';
import '../models/bus_info.dart';
import '../theme/app_colors.dart';
import '../widgets/detail_tile.dart';
import '../widgets/stop_tile.dart';
import 'live_bus_location_screen.dart';

class BusStatusScreen extends StatelessWidget {
  final BusInfo bus;

  const BusStatusScreen({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Bus Status',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC70082), Color(0xFFA30063)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: const BoxDecoration(
                          color: Colors.white24,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.directions_bus,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Active Bus',
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          Text(
                            bus.id,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: bus.status == 'Moving'
                              ? AppColors.successGreen
                              : Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        bus.status == 'Moving'
                            ? 'Currently Moving'
                            : 'Currently Stopped',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Status Details',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 16),
            DetailTile(
              icon: Icons.access_time,
              iconColor: AppColors.primaryPink,
              label: 'Last Updated',
              value: bus.lastUpdated,
            ),
            const SizedBox(height: 14),
            DetailTile(
              icon: Icons.location_on_outlined,
              iconColor: AppColors.successGreen,
              label: 'Current Location',
              value: bus.location,
            ),
            const SizedBox(height: 14),
            DetailTile(
              icon: Icons.navigation_outlined,
              iconColor: Colors.deepPurple,
              label: 'Direction',
              value: bus.route,
            ),
            const SizedBox(height: 22),
            const Text(
              'Next Stops',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            const StopTile(name: 'Library Block'),
            const StopTile(name: 'Engineering Faculty'),
            const StopTile(name: 'Admin Building'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryPink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LiveBusLocationScreen(bus: bus),
                    ),
                  );
                },
                icon: const Icon(Icons.map_outlined),
                label: const Text(
                  'View Live Location',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

