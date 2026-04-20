import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/place_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _placesRef =>
      _firestore.collection('places');

  Future<void> signInAnonymously() async {
    if (_auth.currentUser != null) return;
    await _auth.signInAnonymously();
  }

  Stream<List<PlaceModel>> getPlacesStream() {
    return _placesRef.orderBy('createdAt', descending: true).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) => PlaceModel.fromFirestore(doc)).toList();
    });
  }

  Future<void> addPlace({
    required String name,
    required String category,
    required String address,
    required String description,
    required bool hasRamp,
    required bool hasLift,
    required bool hasAccessibleToilet,
    required bool hasParking,
    required bool independentEntry,
    required double lat,
    required double lng,
  }) async {
    final user = _auth.currentUser;

    final accessibilityLevel = _calculateAccessibilityLevel(
      hasRamp: hasRamp,
      hasLift: hasLift,
      hasAccessibleToilet: hasAccessibleToilet,
      hasParking: hasParking,
      independentEntry: independentEntry,
    );

    final now = DateTime.now().toIso8601String(); // ← createdAt uchun

    final place = PlaceModel(
      id: '',
      name: name,
      category: category,
      address: address,
      description: description,
      hasRamp: hasRamp,
      hasLift: hasLift,
      hasAccessibleToilet: hasAccessibleToilet,
      hasParking: hasParking,
      independentEntry: independentEntry,
      accessibilityLevel: accessibilityLevel,
      lat: lat,
      lng: lng,
      source: user?.uid ?? 'anonymous', // ← kim qo'shgani
      createdAt: now, // ← sana String formatda
    );

    await _placesRef.add(place.toMap());
  }

  String _calculateAccessibilityLevel({
    required bool hasRamp,
    required bool hasLift,
    required bool hasAccessibleToilet,
    required bool hasParking,
    required bool independentEntry,
  }) {
    final score = [
      hasRamp,
      hasLift,
      hasAccessibleToilet,
      hasParking,
      independentEntry,
    ].where((e) => e).length;

    if (score >= 4) return 'Mos';
    if (score >= 2) return 'Qisman mos';
    return 'Mos emas';
  }
}
