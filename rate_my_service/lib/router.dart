import 'package:go_router/go_router.dart';
import 'package:rate_my_service/screens/splash_screen.dart';
import 'package:rate_my_service/screens/onboarding_screen.dart';
import 'package:rate_my_service/screens/main_shell.dart';
import 'package:rate_my_service/screens/home_screen.dart';
import 'package:rate_my_service/screens/explore_screen.dart';
import 'package:rate_my_service/screens/scan_screen.dart';
import 'package:rate_my_service/screens/rewards_screen.dart';
import 'package:rate_my_service/screens/profile_screen.dart';
import 'package:rate_my_service/screens/service_provider_screen.dart';
import 'package:rate_my_service/screens/scan_complete_screen.dart';
import 'package:rate_my_service/screens/staff_rating_screen.dart';
import 'package:rate_my_service/screens/leave_tip_screen.dart';
import 'package:rate_my_service/screens/reward_detail_screen.dart';
import 'package:rate_my_service/screens/my_reviews_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (ctx, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (ctx, state) => const OnboardingScreen(),
    ),
    ShellRoute(
      builder: (ctx, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          builder: (ctx, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/explore',
          builder: (ctx, state) => const ExploreScreen(),
        ),
        GoRoute(
          path: '/scan',
          builder: (ctx, state) => const ScanScreen(),
        ),
        GoRoute(
          path: '/rewards',
          builder: (ctx, state) => const RewardsScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (ctx, state) => const ProfileScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/service-provider',
      builder: (ctx, state) => const ServiceProviderScreen(),
    ),
    GoRoute(
      path: '/scan-complete',
      builder: (ctx, state) => const ScanCompleteScreen(),
    ),
    GoRoute(
      path: '/staff-rating',
      builder: (ctx, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final index = extra?['index'] as int? ?? 0;
        final total = extra?['total'] as int? ?? 2;
        return StaffRatingScreen(index: index, total: total);
      },
    ),
    GoRoute(
      path: '/leave-tip',
      builder: (ctx, state) => const LeaveTipScreen(),
    ),
    GoRoute(
      path: '/reward-detail',
      builder: (ctx, state) => const RewardDetailScreen(),
    ),
    GoRoute(
      path: '/my-reviews',
      builder: (ctx, state) => const MyReviewsScreen(),
    ),
  ],
);
