class RouteData {
  static const Map<String, dynamic> routes = {
    'ROUTE-1': {
      'name': 'PFC ↔ Main Campus',
      'frequency': 'Every 30 Minutes',
      'hours': '7:00 AM - 11:00 PM',
      'stops': [
        'PUTRA FOOD COURT',
        'HENTIAN KTAG',
        'HENTIAN IBS',
        'HENTIAN FBMK',
        'HENTIAN FSKTM',
        'HENTIAN FAKULTI SAINS',
        'HENTIAN PSAS',
        'HENTIAN FSTM',
        'HENTIAN DEWAN',
      ]
    },

    'ROUTE-3A': {
      'name': 'K10 → Main Campus',
      'frequency': 'Every 45 Minutes',
      'hours': '7:00 AM - 10:30 PM',
      'stops': [
        'HENTIAN K10',
        'HENTIAN FRSB',
        'HENTIAN FBMK',
        'HENTIAN FSKTM',
        'HENTIAN FAKULTI SAINS',
        'HENTIAN PSAS',
        'HENTIAN FSTM',
        'HENTIAN DEWAN BESAR',
      ]
    },

    'ROUTE-3B': {
      'name': 'Main Campus → K10',
      'frequency': 'Every 45 Minutes',
      'hours': '7:00 AM - 10:30 PM',
      'stops': [
        'HENTIAN DEWAN BESAR',
        'HENTIAN FSTM',
        'HENTIAN PSAS',
        'HENTIAN FAKULTI SAINS',
        'HENTIAN FSKTM',
        'HENTIAN FBMK',
        'HENTIAN FRSB',
        'HENTIAN K10',
      ]
    },

    'ROUTE-4': {
      'name': 'KTMB ↔ Main Campus',
      'frequency': 'Every 60 Minutes',
      'hours': '7:30 AM - 10:30 PM',
      'stops': [
        'KTMB',
        'HENTIAN KAA/FBMK',
        'HENTIAN DEWAN BESAR',
        'HENTIAN FSTM',
        'HENTIAN PSAS',
        'HENTIAN FAKULTI SAINS',
      ]
    },
  };
}