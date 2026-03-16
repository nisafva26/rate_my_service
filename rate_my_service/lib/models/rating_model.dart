import 'package:cloud_firestore/cloud_firestore.dart';

class RatingModel {
  final String? id;
  final String userId;
  final String employeeName;
  final String employeeRole;
  final String businessId;
  final String businessName;
  final double rating;
  final List<String> tags;
  final String comment;
  final DateTime createdAt;

  const RatingModel({
    this.id,
    required this.userId,
    required this.employeeName,
    required this.employeeRole,
    required this.businessId,
    required this.businessName,
    required this.rating,
    required this.tags,
    required this.comment,
    required this.createdAt,
  });

  factory RatingModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RatingModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      employeeName: data['employeeName'] as String? ?? '',
      employeeRole: data['employeeRole'] as String? ?? '',
      businessId: data['businessId'] as String? ?? '',
      businessName: data['businessName'] as String? ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      tags: List<String>.from(data['tags'] as List? ?? []),
      comment: data['comment'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'employeeName': employeeName,
        'employeeRole': employeeRole,
        'businessId': businessId,
        'businessName': businessName,
        'rating': rating,
        'tags': tags,
        'comment': comment,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
