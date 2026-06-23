import 'package:flutter/material.dart';
import '../models/bus_info.dart';
import '../screens/bus_status_screen.dart';
import '../theme/app_colors.dart';
import '../data/route_data.dart';

class BusCard extends StatelessWidget {
  final BusInfo bus;

  const BusCard({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    final routeInfo = RouteData.routes[bus.id] ?? {};
    final routeName = routeInfo['name'] ?? bus.route;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BusStatusScreen(bus: bus),
          ),
        );
      },
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: bus.active
                    ? AppColors.lightPink
                    : Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.directions_bus,
                color: bus.active
                    ? AppColors.primaryPink
                    : Colors.grey,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        bus.id,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        bus.active ? 'In Service' : 'Out of Service',
                        style: TextStyle(
                          color: bus.active
                              ? AppColors.successGreen
                              : AppColors.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    routeName,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 14,
                        color: AppColors.primaryPink,
                        ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Current: ${bus.location}',
                         style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 6),

                  Text(
                    'Last updated: ${bus.lastUpdated}',
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right,
              color: AppColors.primaryPink,
            ),
          ],
        ),
      ),
    );
  }
}