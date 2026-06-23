import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/bus_info.dart';

class FirebaseBusService {
  final DatabaseReference _busRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL:
        'https://student-bus-tracker-e03fc-default-rtdb.asia-southeast1.firebasedatabase.app',
  ).ref().child('buses');

  Stream<List<BusInfo>> getBuses() {
    return _busRef.onValue.map((event) {
      final data = event.snapshot.value;

      if (data == null) {
        return [];
      }

      final busesMap = Map<String, dynamic>.from(data as Map);

      return busesMap.entries.map((entry) {
        final busData = Map<String, dynamic>.from(entry.value as Map);

        return BusInfo(
          id: busData['id'] ?? '',
          route: busData['route'] ?? '',
          location: busData['location'] ?? '',
          status: busData['status'] ?? '',
          lastUpdated: busData['lastUpdated'] ?? '',
          active: busData['active'] ?? false,
          latitude: (busData['latitude'] ?? 0).toDouble(),
          longitude: (busData['longitude'] ?? 0).toDouble(),
        );
      }).toList();
    });
  }
}