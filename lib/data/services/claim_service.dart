import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/claim_model.dart';

class ClaimService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference get _claims => _db.collection('claims');

  Future<String> _generateNextClaimId() async {
    final snap = await _claims.orderBy('claim_id', descending: true).limit(1).get();
    if (snap.docs.isEmpty) return 'CLM-001';
    final lastId = (snap.docs.first.data() as Map<String, dynamic>)['claim_id'] as String;
    final lastNum = int.parse(lastId.split('-').last);
    final nextNum = (lastNum + 1).toString().padLeft(3, '0');
    return 'CLM-$nextNum';
  }

  Future<void> submitClaim({
    required String foundItemId,
    required String proofDescription,
    required String userId,
  }) async {
    final claimId = await _generateNextClaimId();
    await _claims.doc(claimId).set({
      'claim_id': claimId,
      'found_item_id': foundItemId,
      'proof_description': proofDescription,
      'user_id': userId,
      'review': {
        'status': 'pending',
        'reviwed_by': null,
        'reviewed_notes': null,
        'reviewed_at': null,
      },
      'created_at': FieldValue.serverTimestamp(),
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  /// For the Admin Review Dashboard.
  Stream<List<ClaimModel>> watchPendingClaims() {
    return _claims.snapshots().map((snap) => snap.docs
        .map((doc) => ClaimModel.fromMap(doc.data() as Map<String, dynamic>))
        .where((claim) => claim.status == 'pending')
        .toList());
  }

  Future<void> reviewClaim({
    required String claimId,
    required String decision, // 'approved' | 'rejected'
    required String adminUserId,
    String? notes,
  }) async {
    await _claims.doc(claimId).update({
      'review.status': decision,
      'review.reviwed_by': adminUserId,
      'review.reviewed_notes': notes,
      'review.reviewed_at': FieldValue.serverTimestamp(),
      'updated_at': FieldValue.serverTimestamp(),
    });
  }
}