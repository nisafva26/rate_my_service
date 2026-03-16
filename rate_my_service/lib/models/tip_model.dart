import 'package:cloud_firestore/cloud_firestore.dart';

class TipModel {
  final String? id;
  final String userId;
  final String employeeName;
  final String businessName;
  final int amount;
  final DateTime createdAt;

  const TipModel({
    this.id,
    required this.userId,
    required this.employeeName,
    required this.businessName,
    required this.amount,
    required this.createdAt,
  });

  factory TipModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TipModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      employeeName: data['employeeName'] as String? ?? '',
      businessName: data['businessName'] as String? ?? '',
      amount: data['amount'] as int? ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'employeeName': employeeName,
        'businessName': businessName,
        'amount': amount,
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
