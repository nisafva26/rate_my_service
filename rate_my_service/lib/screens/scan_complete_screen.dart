import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_my_service/app_theme.dart';

class ScanCompleteScreen extends StatelessWidget {
  const ScanCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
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
              ),
              const Spacer(),
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle_rounded,
                      color: AppColors.primary, size: 56),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Staff Members Added',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '2 Person to rate',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textGrey,
                ),
              ),
              const SizedBox(height: 32),
              _StaffMemberTile(
                name: 'Ahmed Al Mansoori',
                role: 'Waiter',
                initial: 'A',
              ),
              const SizedBox(height: 12),
              _StaffMemberTile(
                name: 'Sara Johnson',
                role: 'Chef',
                initial: 'S',
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => context.push('/staff-rating',
                    extra: {'index': 0, 'total': 2}),
                child: const Text('Start Rating',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.go('/home'),
                child: const Text(
                  'Skip for Now',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaffMemberTile extends StatelessWidget {
  final String name;
  final String role;
  final String initial;
  const _StaffMemberTile({
    required this.name,
    required this.role,
    required this.initial,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary,
            radius: 24,
            child: Text(
              initial,
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: AppColors.textDark)),
              Text(role,
                  style: const TextStyle(
                      color: AppColors.textGrey, fontSize: 13)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded,
              color: AppColors.grey, size: 22),
        ],
      ),
    );
  }
}
