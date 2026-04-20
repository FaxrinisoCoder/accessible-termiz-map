import '../models/place_model.dart';

final List<PlaceModel> placesData = [
  PlaceModel(
    id: '1',
    name: 'Termiz shahar poliklinikasi',
    source: 'local',
    category: 'Shifoxona',
    address: 'Termiz shahri, Al-Termiziy ko‘chasi',
    description:
        'Kirish qismida pandus mavjud. Aravacha bilan kirish nisbatan qulay. Hojatxona moslashtirilgan.',
    hasRamp: true,
    hasLift: false,
    hasAccessibleToilet: true,
    hasParking: true,
    independentEntry: true,
    accessibilityLevel: 'Mos',
    lat: 37.2240,
    lng: 67.2780,
    createdAt: '2024-01-01'
  ),
  PlaceModel(
    id: '2',
    name: 'Termiz davlat universiteti',
    source: 'local',
    category: 'Ta’lim',
    address: 'Termiz shahri, Barkamol avlod ko‘chasi',
    description:
        'Ba’zi binolarda qulay kirish bor, ayrim joylarda esa yordam kerak bo‘lishi mumkin.',
    hasRamp: true,
    hasLift: true,
    hasAccessibleToilet: false,
    hasParking: true,
    independentEntry: false,
    accessibilityLevel: 'Qisman mos',
    lat: 37.2320,
    lng: 67.2810,
    createdAt: '2024-04-02'
  ),
  PlaceModel(
    id: '3',
    name: 'Markaziy bank filiali',
    category: 'Bank',
    address: 'Termiz shahri, Mustaqillik ko‘chasi',
    description:
        'Pandus yo‘q, kirish joyi noqulay. Mustaqil kirish qiyin bo‘lishi mumkin.',
    hasRamp: false,
    hasLift: false,
    hasAccessibleToilet: false,
    hasParking: false,
    independentEntry: false,
    accessibilityLevel: 'Mos emas',
    lat: 37.2295,
    lng: 67.2725,
    source: 'local',
    createdAt: '2024-04-03'
  ),
  PlaceModel(
    id: '4',
    name: 'Viloyat kutubxonasi',
    category: 'Kutubxona',
    address: 'Termiz shahri, Yoshlar markazi yaqinida',
    description:
        'Pandus bor, ichki harakat qulay. Avtoturargoh ham mavjud.',
    hasRamp: true,
    hasLift: false,
    hasAccessibleToilet: true,
    hasParking: true,
    independentEntry: true,
    accessibilityLevel: 'Mos',
    lat: 37.2265,
    lng: 67.2860,
    source: 'local',
    createdAt: '2024-03-03'
  ),
  PlaceModel(
    id: '5',
    name: 'Davlat xizmatlari markazi',
    category: 'Davlat idorasi',
    address: 'Termiz tumani markazi',
    description:
        'Kirish qismi qisman moslashtirilgan. Ayrim joylarda yordam talab qilinadi.',
    hasRamp: true,
    hasLift: false,
    hasAccessibleToilet: false,
    hasParking: true,
    independentEntry: false,
    accessibilityLevel: 'Qisman mos',
    lat: 37.2190,
    lng: 67.2890,
    source: 'local',
    createdAt: '2024-02-03'
  ),
];