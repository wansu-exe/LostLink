
import 'package:cloud_firestore/cloud_firestore.dart';

enum ItemStatus {
  lost,
  found,
}

enum NotificationType {
  update,
  match,
  claimed,
  reminder,
}

class ItemModel {
  final String id;
  final String name;
  final String description;
  final String location;
  final DateTime date;
  final ItemStatus status;
  final String? imageUrl;
  final String reportedBy;
  final String category;

  final String locationId;
  final String userId;
  final DateTime updatedAt;

  ItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.date,
    required this.status,
    this.imageUrl,
    required this.reportedBy,
    required this.category,
    this.locationId = '',
    this.userId = '',
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? date;

  String get itemId => id;
  String get itemName => name;
  bool get found => status == ItemStatus.found;
  String? get imagePath => imageUrl;
  DateTime get createdAt => date;

  static String _readString(
    Map<String, dynamic> data,
    String key, {
    String fallback = '',
  }) {
    final value = data[key];

    if (value == null) return fallback;
    if (value is String) return value;

    return value.toString();
  }

  static DateTime _readDate(
    Map<String, dynamic> data,
    String key, {
    DateTime? fallback,
  }) {
    final value = data[key];

    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;

    return fallback ?? DateTime.now();
  }

  factory ItemModel.fromMap(Map<String, dynamic> d) {
    final createdAt = _readDate(d, 'created_at');

    final found = d['found'] == true ||
        _readString(d, 'status').toLowerCase() == 'found';

    final locationName = _readString(
      d,
      'location_name',
      fallback: _readString(
        d,
        'location_id',
        fallback: 'Unknown location',
      ),
    );

    final image = _readString(d, 'image_path');

    return ItemModel(
      id: _readString(d, 'item_id'),
      name: _readString(d, 'item_name', fallback: 'Unnamed item'),
      description: _readString(d, 'description'),
      location: locationName.isEmpty ? 'Unknown location' : locationName,
      date: createdAt,
      status: found ? ItemStatus.found : ItemStatus.lost,
      imageUrl: image.isEmpty ? null : image,
      reportedBy: _readString(
        d,
        'reported_by',
        fallback: _readString(
          d,
          'user_id',
          fallback: 'Unknown user',
        ),
      ),
      category: _readString(d, 'category', fallback: 'Others'),
      locationId: _readString(d, 'location_id'),
      userId: _readString(d, 'user_id'),
      updatedAt: _readDate(
        d,
        'updated_at',
        fallback: createdAt,
      ),
    );
  }
}

class NotificationModel {
  final String id;
  final String message;
  final DateTime time;
  final NotificationType type;
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.message,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}
