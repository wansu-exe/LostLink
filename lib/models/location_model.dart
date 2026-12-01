import 'package:cloud_firestore/cloud_firestore.dart';

class LocationModel {
  final String locationId;
  final String locationName;
  final String description;
  final DateTime createdAt;

  LocationModel({
    required this.locationId,
    required this.locationName,
    required this.description,
    required this.createdAt,
  });

  factory LocationModel.fromMap(Map<String, dynamic> d) {
    return LocationModel(
      locationId: d['location_id'] ?? '',
      locationName: d['location_name'] ?? '',
      description: d['description'] ?? '',
      createdAt: (d['created_at'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}