import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_my_service/app_theme.dart';
import 'package:rate_my_service/models/tip_model.dart';
import 'package:rate_my_service/services/firestore_service.dart';

class LeaveTipScreen extends StatefulWidget {
  final String employeeName;
  final String employeeRole;
  final String businessName;

  const LeaveTipScreen({
    super.key,
    required this.employeeName,
    required this.employeeRole,
    required this.businessName,
  });

  @override
  State<LeaveTipScreen> createState() => _LeaveTipScreenState();
}

class _LeaveTipScreenState extends State<LeaveTipScreen> {
  int _selectedTip = 1;
  bool _saving = false;

  final List<_TipOption> _tips = [
    _TipOption(label: 'No Tip', amount: 0),
    _TipOption(label: '5 AED', amount: 5),
    _TipOption(label: '10 AED', amount: 10),
    _TipOption(label: '20 AED', amount: 20),
    _TipOption(label: '50 AED', amount: 50),
    _TipOption(label: 'Custom', amount: -1),
  ];

  Future<void> _submitTip() async {
    setState(() => _saving = true);
    final amount = _selectedTip < _tips.length ? _tips[_selectedTip].amount : 0;
    if (amount > 0) {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      await FirestoreService().saveTip(TipModel(
        userId: uid,
        employeeName: widget.employeeName,
        businessName: widget.businessName,
        amount: amount,
        createdAt: DateTime.now(),
      ));
    }
    if (!mounted) return;
    setState(() => _saving = false);
    context.go('/home');
  }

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
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Leave a Tip',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Show your appreciation for great service',
                style: TextStyle(fontSize: 15, color: AppColors.textGrey),
              ),
              const SizedBox(height: 32),
              _StaffTipCard(
                name: widget.employeeName,
                role: widget.employeeRole,
                initial: widget.employeeName.isNotEmpty
                    ? widget.employeeName[0].toUpperCase()
                    : '?',
                tipAmount:
                    _selectedTip < _tips.length && _tips[_selectedTip].amount > 0
                        ? _tips[_selectedTip].amount
                        : 0,
              ),
              const SizedBox(height: 24),
              const Text(
                'Select Tip Amount',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2.4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _tips.length,
                itemBuilder: (ctx, i) {
                  final selected = i == _selectedTip;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedTip = i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.greyLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : const Color(0xFFE0E0E0),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _tips[i].label,
                          style: TextStyle(
                            color: selected ? AppColors.white : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _saving ? null : _submitTip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text(
                        'Submit & Finish',
                        style:
                            TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _saving ? null : () => context.go('/home'),
                child: const Text(
                  'Skip Tip',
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

class _TipOption {
  final String label;
  final int amount;
  const _TipOption({required this.label, required this.amount});
}

class _StaffTipCard extends StatelessWidget {
  final String name;
  final String role;
  final String initial;
  final int tipAmount;

  const _StaffTipCard({
    required this.name,
    required this.role,
    required this.initial,
    required this.tipAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C1C1E), AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white30,
            radius: 28,
            child: Text(
              initial,
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  role,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            tipAmount > 0 ? '$tipAmount AED' : '—',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
