import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_my_service/app_theme.dart';

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key});

  final List<_ReviewData> reviews = const [
    _ReviewData(
      business: 'RPM Grooming Hub',
      staffName: 'Ahmed Al Mansoori',
      date: '23 Dec 2025',
      rating: 5,
      comment: 'Ahmed was incredibly professional and gave me the best haircut.',
    ),
    _ReviewData(
      business: 'Book Nook',
      staffName: 'Sara Johnson',
      date: '12 Dec 2025',
      rating: 4,
      comment: 'Great service and very helpful with recommendations.',
    ),
    _ReviewData(
      business: 'Coya Restaurant',
      staffName: 'Omar Al Rashid',
      date: '01 Dec 2025',
      rating: 5,
      comment: 'Excellent dining experience, staff was attentive.',
    ),
    _ReviewData(
      business: 'Sopranos',
      staffName: 'Maria Costa',
      date: '15 Nov 2025',
      rating: 3,
      comment: 'Good food, service was a bit slow.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyLight,
      appBar: AppBar(
        backgroundColor: AppColors.dark,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.white, size: 20),
        ),
        title: const Text(
          'My Reviews',
          style: TextStyle(
              color: AppColors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reviews.length,
        itemBuilder: (ctx, i) => _ReviewCard(review: reviews[i]),
      ),
    );
  }
}

class _ReviewData {
  final String business;
  final String staffName;
  final String date;
  final int rating;
  final String comment;

  const _ReviewData({
    required this.business,
    required this.staffName,
    required this.date,
    required this.rating,
    required this.comment,
  });
}

class _ReviewCard extends StatelessWidget {
  final _ReviewData review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 6,
              offset: Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.storefront_rounded,
                    color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.business,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      review.staffName,
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
              Text(
                review.date,
                style: const TextStyle(
                    color: AppColors.textGrey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              5,
              (i) => Icon(
                i < review.rating ? Icons.star_rounded : Icons.star_border_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            review.comment,
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
