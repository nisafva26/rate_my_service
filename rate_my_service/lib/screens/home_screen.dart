import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_my_service/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyLight,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Header()),
          SliverToBoxAdapter(child: _CategoryRow()),
          SliverToBoxAdapter(child: _CouponBanner()),
          SliverToBoxAdapter(child: _RecentlyVisitedSection(context: context)),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.dark,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 18),
              const SizedBox(width: 6),
              const Text(
                'Abu Dhabi, UAE',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppColors.white, size: 20),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Location',
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(width: 12),
                      Icon(Icons.search_rounded, color: AppColors.grey),
                      SizedBox(width: 8),
                      Text(
                        'Search for services',
                        style: TextStyle(color: AppColors.grey, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.tune_rounded, color: AppColors.textDark),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final List<_Category> categories = const [
    _Category(icon: Icons.restaurant_rounded, label: 'Dining'),
    _Category(icon: Icons.content_cut_rounded, label: 'Grooming'),
    _Category(icon: Icons.directions_car_rounded, label: 'Auto'),
    _Category(icon: Icons.shopping_bag_rounded, label: 'Shopping'),
    _Category(icon: Icons.build_rounded, label: 'Services'),
    _Category(icon: Icons.near_me_rounded, label: 'Nearby', isActive: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.dark,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories
            .map((c) => _CategoryIcon(category: c))
            .toList(),
      ),
    );
  }
}

class _Category {
  final IconData icon;
  final String label;
  final bool isActive;
  const _Category({required this.icon, required this.label, this.isActive = false});
}

class _CategoryIcon extends StatelessWidget {
  final _Category category;
  const _CategoryIcon({required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: category.isActive ? AppColors.primary : const Color(0xFF2C2C2E),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(category.icon, color: AppColors.white, size: 22),
        ),
      ],
    );
  }
}

class _CouponBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF1C1C1E), Color(0xFF4A1500)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.restaurant_rounded,
                          color: AppColors.white, size: 16),
                    ),
                    const SizedBox(width: 8),
                    const Text('Coya Restaurant',
                        style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                    const Spacer(),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('Expires soon!',
                          style:
                              TextStyle(color: AppColors.white, fontSize: 11)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  '20%',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Text(
                  'on bills above 100 AED',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
              ),
              onPressed: () {},
              child: const Text('Use Coupon',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Row(
              children: List.generate(
                4,
                (i) => Container(
                  margin: const EdgeInsets.only(right: 6),
                  width: i == 0 ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == 0 ? AppColors.primary : Colors.white38,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentlyVisitedSection extends StatelessWidget {
  final BuildContext context;
  const _RecentlyVisitedSection({required this.context});

  final List<_ServiceData> services = const [
    _ServiceData(
      name: 'RPM Grooming Hub',
      date: '23 Dec 2025',
      rating: 4,
    ),
    _ServiceData(
      name: 'Book Nook',
      date: '12 Dec 2025',
      rating: 3,
    ),
    _ServiceData(
      name: 'Coya Restaurant',
      date: '01 Dec 2025',
      rating: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Text(
            'Recently Visited',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
        ...services.map((s) => _ServiceCard(service: s, context: context)),
        const SizedBox(height: 80),
      ],
    );
  }
}

class _ServiceData {
  final String name;
  final String date;
  final int rating;
  const _ServiceData({required this.name, required this.date, required this.rating});
}

class _ServiceCard extends StatelessWidget {
  final _ServiceData service;
  final BuildContext context;
  const _ServiceCard({required this.service, required this.context});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/service-provider'),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                color: const Color(0xFFE0E0E0),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.3),
                    AppColors.dark.withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Icon(Icons.storefront_rounded, color: Colors.white54, size: 48),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    service.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Last visited',
                        style: TextStyle(color: AppColors.textGrey, fontSize: 11),
                      ),
                      Text(
                        service.date,
                        style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 12,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: List.generate(
                  7,
                  (i) => Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Icon(
                      i < service.rating ? Icons.star_rounded : Icons.star_border_rounded,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
