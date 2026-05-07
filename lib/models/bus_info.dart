class BusInfo {
  final String id;
  final String route;
  final String location;
  final String status;
  final String lastUpdated;
  final bool active;

  const BusInfo({
    required this.id,
    required this.route,
    required this.location,
    required this.status,
    required this.lastUpdated,
    required this.active,
  });
}

