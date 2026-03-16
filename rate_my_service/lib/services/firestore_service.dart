import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rate_my_service/models/rating_model.dart';
import 'package:rate_my_service/models/tip_model.dart';
import 'package:rate_my_service/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  Future<void> saveRating(RatingModel rating) async {
    if (_uid == null) return;
    await _db.collection('ratings').add(rating.toMap());
    await _db.collection('users').doc(_uid).update({
      'totalReviews': FieldValue.increment(1),
      'totalScans': FieldValue.increment(1),
    });
  }

  Future<void> saveTip(TipModel tip) async {
    if (_uid == null) return;
    if (tip.amount > 0) {
      await _db.collection('tips').add(tip.toMap());
    }
  }

  Future<List<RatingModel>> getMyRatings() async {
    if (_uid == null) return [];
    final snap = await _db
        .collection('ratings')
        .where('userId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .limit(20)
        .get();
    return snap.docs.map(RatingModel.fromDoc).toList();
  }

  Stream<UserModel?> userProfileStream() {
    if (_uid == null) return Stream.value(null);
    return _db.collection('users').doc(_uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromDoc(doc);
    });
  }

  Future<UserModel?> getUserProfile() async {
    if (_uid == null) return null;
    final doc = await _db.collection('users').doc(_uid).get();
    if (!doc.exists) return null;
    return UserModel.fromDoc(doc);
  }
}
