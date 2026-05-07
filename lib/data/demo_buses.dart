import '../models/bus_info.dart';

const List<BusInfo> demoBuses = [
  BusInfo(
    id: 'BUS-301',
    route: 'North Route',
    location: 'Main Campus Area',
    status: 'Moving',
    lastUpdated: '10:19 PM',
    active: true,
  ),
  BusInfo(
    id: 'BUS-302',
    route: 'South Route',
    location: 'Main Campus - South Route',
    status: 'Moving',
    lastUpdated: '10:17 PM',
    active: true,
  ),
  BusInfo(
    id: 'BUS-303',
    route: 'Library - Engineering',
    location: 'Library - Engineering Building',
    status: 'Moving',
    lastUpdated: '10:15 PM',
    active: true,
  ),
  BusInfo(
    id: 'BUS-304',
    route: 'Hostel - Main Campus',
    location: 'Hostel - Main Campus',
    status: 'Stopped',
    lastUpdated: '10:10 PM',
    active: false,
  ),
];

