import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_my_service/app_theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Open Now', 'Rating 4+', 'Offers'];

  final List<_BusinessData> _businesses = const [
    _BusinessData(
      name: 'Al Mrzab Traditional Restaurant',
      category: 'Restaurant',
      rating: 4.8,
      distance: '1.2 km',
      isOpen: true,
    ),
    _BusinessData(
      name: 'Sopranos Wood Fired Pizza',
      category: 'Restaurant',
      rating: 4.5,
      distance: '2.0 km',
      isOpen: true,
    ),
    _BusinessData(
      name: 'RPM Grooming Hub',
      category: 'Grooming',
      rating: 4.7,
      distance: '0.8 km',
      isOpen: false,
    ),
    _BusinessData(
      name: 'Coya Restaurant',
      category: 'Fine Dining',
      rating: 4.9,
      distance: '3.1 km',
      isOpen: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explore',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.greyLight,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              children: [
                                SizedBox(width: 12),
                                Icon(Icons.search_rounded, color: AppColors.grey),
                                SizedBox(width: 8),
                                Text(
                                  'Search for services near you',
                                  style: TextStyle(
                                      color: AppColors.grey, fontSize: 14),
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
                            color: AppColors.greyLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.tune_rounded,
                              color: AppColors.textDark),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (ctx, i) {
                          final selected = i == _selectedFilter;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedFilter = i),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.dark
                                    : AppColors.greyLight,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _filters[i],
                                style: TextStyle(
                                  color: selected
                                      ? AppColors.white
                                      : AppColors.textDark,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _MapPlaceholder(),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Nearby Places',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._businesses
                      .map((b) => _BusinessListTile(business: b, context: context)),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,
      color: const Color(0xFFE8EAF0),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.map_rounded, size: 60, color: Colors.grey),
                const SizedBox(height: 8),
                Text(
                  'Map View',
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),
              ],
            ),
          ),
          Positioned(
            top: 20,
            left: 80,
            child: _MapPin(label: 'Al Mrzab', active: true),
          ),
          Positioned(
            top: 80,
            right: 60,
            child: _MapPin(label: 'Sopranos'),
          ),
          Positioned(
            bottom: 60,
            left: 120,
            child: _MapPin(label: 'RPM Grooming'),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final String label;
  final bool active;
  const _MapPin({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.restaurant_rounded,
                  color: active ? AppColors.white : AppColors.primary, size: 14),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: active ? AppColors.white : AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
        Icon(Icons.arrow_drop_down_rounded,
            color: active ? AppColors.primary : AppColors.white, size: 16),
      ],
    );
  }
}

class _BusinessData {
  final String name;
  final String category;
  final double rating;
  final String distance;
  final bool isOpen;
  const _BusinessData({
    required this.name,
    required this.category,
    required this.rating,
    required this.distance,
    required this.isOpen,
  });
}

class _BusinessListTile extends StatelessWidget {
  final _BusinessData business;
  final BuildContext context;
  const _BusinessListTile({required this.business, required this.context});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/service-provider'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.storefront_rounded,
                  color: AppColors.primary, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    business.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: AppColors.starColor, size: 15),
                      Text(
                        ' ${business.rating}',
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textGrey),
                      ),
                      const Text(' · ',
                          style: TextStyle(color: AppColors.textGrey)),
                      Text(business.category,
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.textGrey)),
                      const Text(' · ',
                          style: TextStyle(color: AppColors.textGrey)),
                      Text(business.distance,
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.textGrey)),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: business.isOpen
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                business.isOpen ? 'Open' : 'Closed',
                style: TextStyle(
                  fontSize: 12,
                  color: business.isOpen ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
