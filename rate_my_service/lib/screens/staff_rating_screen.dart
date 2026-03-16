import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:rate_my_service/app_theme.dart';

class StaffRatingScreen extends StatefulWidget {
  final int index;
  final int total;
  const StaffRatingScreen({super.key, required this.index, required this.total});

  @override
  State<StaffRatingScreen> createState() => _StaffRatingScreenState();
}

class _StaffRatingScreenState extends State<StaffRatingScreen> {
  double _rating = 0;
  final _feedbackController = TextEditingController();
  final List<String> _selectedTags = [];

  final List<String> _names = ['Ahmed Al Mansoori', 'Sara Johnson'];
  final List<String> _roles = ['Waiter', 'Chef'];

  final List<String> _tags = [
    'Friendly', 'Professional', 'Quick Service',
    'Helpful', 'Attentive', 'Great Attitude',
  ];

  @override
  Widget build(BuildContext context) {
    final name = _names[widget.index % _names.length];
    final role = _roles[widget.index % _roles.length];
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
                    name[0],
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
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                role,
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
                onPressed: () {
                  if (widget.index < widget.total - 1) {
                    context.pushReplacement('/staff-rating',
                        extra: {'index': widget.index + 1, 'total': widget.total});
                  } else {
                    context.push('/leave-tip');
                  }
                },
                child: Text(
                  widget.index < widget.total - 1
                      ? 'Next Staff Member'
                      : 'Continue to Tip',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  if (widget.index < widget.total - 1) {
                    context.pushReplacement('/staff-rating',
                        extra: {'index': widget.index + 1, 'total': widget.total});
                  } else {
                    context.push('/leave-tip');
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
