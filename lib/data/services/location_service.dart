import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/location_model.dart';

class LocationService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference get _locations => _db.collection('locations');

  /// For a dropdown in the Report Item screen.
  Stream<List<LocationModel>> watchLocations() {
    return _locations.snapshots().map((snap) => snap.docs
        .map((doc) => LocationModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList());
  }

  Future<LocationModel?> getLocation(String locationId) async {
    final doc = await _locations.doc(locationId).get();
    if (!doc.exists) return null;
    return LocationModel.fromMap(doc.data() as Map<String, dynamic>);
  }
}