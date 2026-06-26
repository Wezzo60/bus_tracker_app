import 'package:firebase_database/firebase_database.dart';
import '../models/bus_info.dart';

class FirebaseBusService {
  final DatabaseReference _busRef =
      FirebaseDatabase.instance.ref();

  Stream<List<BusInfo>> getBuses() {
    return _busRef.onValue.map((event) {
      final data = event.snapshot.value;

      if (data == null) {
        return [];
      }

      final rootMap = Map<String, dynamic>.from(data as Map);

      return rootMap.entries.map((entry) {
        final busData = Map<String, dynamic>.from(entry.value as Map);

        return BusInfo(
          id: entry.key,
          route: busData['route'] ?? '',
          location: busData['location'] ?? '',
          status: busData['status'] ?? '',
          lastUpdated: busData['lastUpdated'] ?? '',
          active: busData['active'] ?? true,
          latitude: (busData['latitude'] ?? 0).toDouble(),
          longitude: (busData['longitude'] ?? 0).toDouble(),
        );
      }).toList();
    });
  }
}