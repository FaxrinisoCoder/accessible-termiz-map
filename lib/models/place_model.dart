import 'package:cloud_firestore/cloud_firestore.dart';

class PlaceModel {
  final String id;
  final String name;
  final String category;
  final String address;
  final String description;
  final bool hasRamp;
  final bool hasLift;
  final bool hasAccessibleToilet;
  final bool hasParking;
  final bool independentEntry;
  final String accessibilityLevel;
  final double lat;
  final double lng;
  final String source;
  final String createdAt;

  PlaceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.description,
    required this.hasRamp,
    required this.hasLift,
    required this.hasAccessibleToilet,
    required this.hasParking,
    required this.independentEntry,
    required this.accessibilityLevel,
    required this.lat,
    required this.lng,
    required this.source,
    required this.createdAt,
  });

  factory PlaceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PlaceModel(
      id: doc.id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      address: data['address'] ?? '',
      description: data['description'] ?? '',
      hasRamp: data['hasRamp'] ?? false,
      hasLift: data['hasLift'] ?? false,
      hasAccessibleToilet: data['hasAccessibleToilet'] ?? false,
      hasParking: data['hasParking'] ?? false,
      independentEntry: data['independentEntry'] ?? false,
      accessibilityLevel: data['accessibilityLevel'] ?? 'Mos emas',
      lat: (data['lat'] ?? 0.0).toDouble(),
      lng: (data['lng'] ?? 0.0).toDouble(),
      source: data['source'] ?? 'firebase',
      createdAt: data['createdAt'] ?? '',
    );
  }

  factory PlaceModel.fromMap(Map<String, dynamic> map) {
    return PlaceModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      address: map['address'] ?? '',
      description: map['description'] ?? '',
      hasRamp: map['hasRamp'] ?? false,
      hasLift: map['hasLift'] ?? false,
      hasAccessibleToilet: map['hasAccessibleToilet'] ?? false,
      hasParking: map['hasParking'] ?? false,
      independentEntry: map['independentEntry'] ?? false,
      accessibilityLevel: map['accessibilityLevel'] ?? 'Mos emas',
      lat: (map['lat'] ?? 0.0).toDouble(),
      lng: (map['lng'] ?? 0.0).toDouble(),
      source: map['source'] ?? 'local',
      createdAt: map['createdAt'] ?? '',
    );
  }

  // fromMap uchun alias
  factory PlaceModel.fromJson(Map<String, dynamic> json) =>
      PlaceModel.fromMap(json);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'address': address,
      'description': description,
      'hasRamp': hasRamp,
      'hasLift': hasLift,
      'hasAccessibleToilet': hasAccessibleToilet,
      'hasParking': hasParking,
      'independentEntry': independentEntry,
      'accessibilityLevel': accessibilityLevel,
      'lat': lat,
      'lng': lng,
      'source': source,
      'createdAt': createdAt,
    };
  }

  // toMap uchun alias
  Map<String, dynamic> toJson() => toMap();

  PlaceModel copyWith({
    String? id,
    String? name,
    String? category,
    String? address,
    String? description,
    bool? hasRamp,
    bool? hasLift,
    bool? hasAccessibleToilet,
    bool? hasParking,
    bool? independentEntry,
    String? accessibilityLevel,
    double? lat,
    double? lng,
    String? source,
    String? createdAt,
  }) {
    return PlaceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      address: address ?? this.address,
      description: description ?? this.description,
      hasRamp: hasRamp ?? this.hasRamp,
      hasLift: hasLift ?? this.hasLift,
      hasAccessibleToilet: hasAccessibleToilet ?? this.hasAccessibleToilet,
      hasParking: hasParking ?? this.hasParking,
      independentEntry: independentEntry ?? this.independentEntry,
      accessibilityLevel: accessibilityLevel ?? this.accessibilityLevel,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
