class RouteData {
  static const Map<String, dynamic> routes = {
    'ROUTE-1': {
      'name': 'PFC ↔ Main Campus',
      'frequency': 'Every 30 Minutes',
      'hours': '7:00 AM - 11:00 PM',
      'stops': [
        {
          'name': 'PUTRA FOOD COURT',
          'lat': 3.0288,
          'lng': 101.7092,
        },
        {
          'name': 'HENTIAN KTAG',
          'lat': 3.0295,
          'lng': 101.7088,
        },
        {
          'name': 'HENTIAN IBS',
          'lat': 3.0302,
          'lng': 101.7084,
        },
        {
          'name': 'HENTIAN FBMK',
          'lat': 3.0310,
          'lng': 101.7080,
        },
        {
          'name': 'HENTIAN FSKTM',
          'lat': 3.0318,
          'lng': 101.7076,
        },
        {
          'name': 'HENTIAN FAKULTI SAINS',
          'lat': 3.0326,
          'lng': 101.7072,
        },
        {
          'name': 'HENTIAN PSAS',
          'lat': 3.0334,
          'lng': 101.7068,
        },
        {
          'name': 'HENTIAN FSTM',
          'lat': 3.0342,
          'lng': 101.7064,
        },
        {
          'name': 'HENTIAN DEWAN',
          'lat': 3.0350,
          'lng': 101.7060,
        },
      ],
    },

    'ROUTE-3A': {
      'name': 'K10 → Main Campus',
      'frequency': 'Every 45 Minutes',
      'hours': '7:00 AM - 10:30 PM',
      'stops': [
        {'name': 'HENTIAN K10', 'lat': 3.0260, 'lng': 101.7130},
        {'name': 'HENTIAN FRSB', 'lat': 3.0270, 'lng': 101.7115},
        {'name': 'HENTIAN FBMK', 'lat': 3.0310, 'lng': 101.7080},
        {'name': 'HENTIAN FSKTM', 'lat': 3.0318, 'lng': 101.7076},
        {'name': 'HENTIAN FAKULTI SAINS', 'lat': 3.0326, 'lng': 101.7072},
        {'name': 'HENTIAN PSAS', 'lat': 3.0334, 'lng': 101.7068},
        {'name': 'HENTIAN FSTM', 'lat': 3.0342, 'lng': 101.7064},
        {'name': 'HENTIAN DEWAN BESAR', 'lat': 3.0350, 'lng': 101.7060},
      ],
    },

    'ROUTE-3B': {
      'name': 'Main Campus → K10',
      'frequency': 'Every 45 Minutes',
      'hours': '7:00 AM - 10:30 PM',
      'stops': [
        {'name': 'HENTIAN DEWAN BESAR', 'lat': 3.0350, 'lng': 101.7060},
        {'name': 'HENTIAN FSTM', 'lat': 3.0342, 'lng': 101.7064},
        {'name': 'HENTIAN PSAS', 'lat': 3.0334, 'lng': 101.7068},
        {'name': 'HENTIAN FAKULTI SAINS', 'lat': 3.0326, 'lng': 101.7072},
        {'name': 'HENTIAN FSKTM', 'lat': 3.0318, 'lng': 101.7076},
        {'name': 'HENTIAN FBMK', 'lat': 3.0310, 'lng': 101.7080},
        {'name': 'HENTIAN FRSB', 'lat': 3.0270, 'lng': 101.7115},
        {'name': 'HENTIAN K10', 'lat': 3.0260, 'lng': 101.7130},
      ],
    },

    'ROUTE-4': {
      'name': 'KTMB ↔ Main Campus',
      'frequency': 'Every 60 Minutes',
      'hours': '7:30 AM - 10:30 PM',
      'stops': [
        {'name': 'KTMB', 'lat': 3.0210, 'lng': 101.7140},
        {'name': 'HENTIAN KAA/FBMK', 'lat': 3.0310, 'lng': 101.7080},
        {'name': 'HENTIAN DEWAN BESAR', 'lat': 3.0350, 'lng': 101.7060},
        {'name': 'HENTIAN FSTM', 'lat': 3.0342, 'lng': 101.7064},
        {'name': 'HENTIAN PSAS', 'lat': 3.0334, 'lng': 101.7068},
        {'name': 'HENTIAN FAKULTI SAINS', 'lat': 3.0326, 'lng': 101.7072},
      ],
    },
  };
}