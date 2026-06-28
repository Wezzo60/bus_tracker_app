import '../models/bus_info.dart';

const List<BusInfo> demoBuses = [
  BusInfo(
    id: 'ROUTE-1',
    route: 'PFC ↔ Main Campus',
    location: 'PUTRA FOOD COURT',
    status: 'Moving',
    lastUpdated: '09:15 PM',
    active: true, // In Service
  ),

  BusInfo(
    id: 'ROUTE-3A',
    route: 'K10 → Main Campus',
    location: '',
    status: 'Waiting',
    lastUpdated: 'Not updated',
    active: false, // Out of Service
  ),

  BusInfo(
    id: 'ROUTE-3B',
    route: 'Main Campus → K10',
    location: '',
    status: 'Waiting',
    lastUpdated: 'Not updated',
    active: false, // Out of Service
  ),

  BusInfo(
    id: 'ROUTE-4',
    route: 'KTMB ↔ Main Campus',
    location: '',
    status: 'Waiting',
    lastUpdated: 'Not updated',
    active: false, // Out of Service
  ),
];