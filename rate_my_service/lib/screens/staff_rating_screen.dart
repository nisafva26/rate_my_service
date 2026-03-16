import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:rate_my_service/app_theme.dart';
import 'package:rate_my_service/models/rating_model.dart';
import 'package:rate_my_service/services/firestore_service.dart';

class StaffRatingScreen extends StatefulWidget {
  final int index;
  final int total;
  final String businessId;
  final String businessName;
  final List<Map<String, String>> employees;

  const StaffRatingScreen({
    super.key,
    required this.index,
    required this.total,
    required this.businessId,
    required this.businessName,
    required this.employees,
  });

  @override
  State<StaffRatingScreen> createState() => _StaffRatingScreenState();
}

class _StaffRatingScreenState extends State<StaffRatingScreen> {
  double _rating = 0;
  final _feedbackController = TextEditingController();
  final List<String> _selectedTags = [];
  bool _saving = false;

  final List<String> _tags = [
    'Friendly', 'Professional', 'Quick Service',
    'Helpful', 'Attentive', 'Great Attitude',
  ];

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  String get _name =>
      widget.employees[widget.index % widget.employees.length]['name'] ?? 'Staff';
  String get _role =>
      widget.employees[widget.index % widget.employees.length]['role'] ?? 'Staff';

  Future<void> _submitAndContinue() async {
    setState(() => _saving = true);

    if (_rating > 0) {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      await FirestoreService().saveRating(RatingModel(
        userId: uid,
        employeeName: _name,
        employeeRole: _role,
        businessId: widget.businessId,
        businessName: widget.businessName,
        rating: _rating,
        tags: List.from(_selectedTags),
        comment: _feedbackController.text.trim(),
        createdAt: DateTime.now(),
      ));
    }

    if (!mounted) return;
    setState(() => _saving = false);

    if (widget.index < widget.total - 1) {
      context.pushReplacement('/staff-rating', extra: {
        'index': widget.index + 1,
        'total': widget.total,
        'businessId': widget.businessId,
        'businessName': widget.businessName,
        'employees': widget.employees,
      });
    } else {
      context.push('/leave-tip', extra: {
        'employeeName': _name,
        'employeeRole': _role,
        'businessName': widget.businessName,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary.withOpacity(0.1),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: AppColors.primary, size: 18),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${widget.index + 1} of ${widget.total} Staff Rating',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: CircleAvatar(
                  backgroundColor: AppColors.primary,
                  radius: 48,
                  child: Text(
                    _name[0],
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 36,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                _role,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.textGrey,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'How was the service?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: RatingBar.builder(
                  initialRating: _rating,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 6),
                  itemBuilder: (ctx, _) =>
                      const Icon(Icons.star_rounded, color: AppColors.primary),
                  onRatingUpdate: (r) => setState(() => _rating = r),
                  itemSize: 48,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'What did they do well?',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _tags.map((tag) {
                  final selected = _selectedTags.contains(tag);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedTags.remove(tag);
                        } else {
                          _selectedTags.add(tag);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.greyLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: selected ? AppColors.white : AppColors.textDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              const Text(
                'Additional comments',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _feedbackController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Write your feedback here...',
                  hintStyle: const TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: AppColors.primary, width: 2),
                  ),
                  filled: true,
                  fillColor: AppColors.greyLight,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saving ? null : _submitAndContinue,
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(
                        widget.index < widget.total - 1
                            ? 'Next Staff Member'
                            : 'Continue to Tip',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w600),
                      ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _saving
                    ? null
                    : () {
                        if (widget.index < widget.total - 1) {
                          context.pushReplacement('/staff-rating', extra: {
                            'index': widget.index + 1,
                            'total': widget.total,
                            'businessId': widget.businessId,
                            'businessName': widget.businessName,
                            'employees': widget.employees,
                          });
                        } else {
                          context.push('/leave-tip', extra: {
                            'employeeName': _name,
                            'employeeRole': _role,
                            'businessName': widget.businessName,
                          });
                        }
                      },
                child: const Text(
                  'Skip this staff',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
