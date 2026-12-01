import 'package:cloud_firestore/cloud_firestore.dart';

class ClaimModel {
  final String claimId;
  final String foundItemId;
  final String proofDescription;
  final String userId;          // the claimant
  final String status;          // nested inside "review" map: pending | approved | rejected
  final String? reviewedBy;     // admin's user_id
  final String? reviewedNotes;
  final DateTime? reviewedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  ClaimModel({
    required this.claimId,
    required this.foundItemId,
    required this.proofDescription,
    required this.userId,
    required this.status,
    this.reviewedBy,
    this.reviewedNotes,
    this.reviewedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClaimModel.fromMap(Map<String, dynamic> d) {
    final review = d['review'] as Map<String, dynamic>? ?? {};
    return ClaimModel(
      claimId: d['claim_id'] ?? '',
      foundItemId: d['found_item_id'] ?? '',
      proofDescription: d['proof_description'] ?? '',
      userId: d['user_id'] ?? '',
      status: review['status'] ?? 'pending',
      reviewedBy: review['reviwed_by'], // NOTE: matches the typo already in your DB
      reviewedNotes: review['reviewed_notes'],
      reviewedAt: (review['reviewed_at'] as Timestamp?)?.toDate(),
      createdAt: (d['created_at'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (d['updated_at'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}