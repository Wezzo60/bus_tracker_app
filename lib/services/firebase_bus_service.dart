import 'package:firebase_database/firebase_database.dart';
import '../data/route_data.dart';
import '../models/bus_info.dart';

class FirebaseBusService {
  final DatabaseReference _busRef = FirebaseDatabase.instance.ref();

  Stream<List<BusInfo>> getBuses() {
    return _busRef.onValue.map((event) {
      final data = event.snapshot.value;
      final rootMap = data == null ? {} : Map<String, dynamic>.from(data as Map);

      return RouteData.routes.entries.map((routeEntry) {
        final routeId = routeEntry.key;
        final routeInfo = routeEntry.value;

        final firebaseData = rootMap[routeId] != null
            ? Map<String, dynamic>.from(rootMap[routeId] as Map)
            : {};

        return BusInfo(
          id: routeId,
          route: routeInfo['name'] ?? '',
          location: firebaseData['location'] ?? 'PUTRA FOOD COURT',
          status: firebaseData['status'] ?? 'Waiting',
          lastUpdated: firebaseData['lastUpdated'] ?? 'Not updated',
          active: firebaseData['active'] ?? false,
          latitude: (firebaseData['latitude'] ?? 0).toDouble(),
          longitude: (firebaseData['longitude'] ?? 0).toDouble(),
        );
      }).toList();
    });
  }
}