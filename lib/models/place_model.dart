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
  final DateTime? createdAt;
  final String? createdBy;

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
    this.createdAt,
    this.createdBy,
  });

  factory PlaceModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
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
      lat: (data['lat'] ?? 0).toDouble(),
      lng: (data['lng'] ?? 0).toDouble(),
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
      createdBy: data['createdBy'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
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
      'createdAt': FieldValue.serverTimestamp(),
      'createdBy': createdBy,
    };
  }
}