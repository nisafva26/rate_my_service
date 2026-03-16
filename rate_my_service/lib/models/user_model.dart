import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String displayName;
  final String email;
  final int totalScans;
  final int totalReviews;
  final int totalRewards;
  final DateTime createdAt;

  const UserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    this.totalScans = 0,
    this.totalReviews = 0,
    this.totalRewards = 0,
    required this.createdAt,
  });

  factory UserModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      displayName: data['displayName'] as String? ?? '',
      email: data['email'] as String? ?? '',
      totalScans: data['totalScans'] as int? ?? 0,
      totalReviews: data['totalReviews'] as int? ?? 0,
      totalRewards: data['totalRewards'] as int? ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'displayName': displayName,
        'email': email,
        'totalScans': totalScans,
        'totalReviews': totalReviews,
        'totalRewards': totalRewards,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
