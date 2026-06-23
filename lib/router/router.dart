import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/welcome_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/hub_screen.dart';
import '../screens/club360_screen.dart';
import '../screens/apply_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/interview_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/installment_screen.dart';
import '../screens/installment_choose_screen.dart';
import '../screens/installment_online_screen.dart';
import '../screens/activation_screen.dart';
import '../screens/member_screen.dart';
import '../screens/settlement_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/reservations_screen.dart';
import '../screens/marketplace_screen.dart';
import '../screens/marketplace_item_screen.dart';
import '../screens/marketplace_list_screen.dart';
import '../screens/pending_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
    GoRoute(path: '/hub', builder: (_, __) => const HubScreen()),
    GoRoute(path: '/club360', builder: (_, __) => const Club360Screen()),
    GoRoute(path: '/apply', builder: (_, __) => const ApplyScreen()),
    GoRoute(path: '/dashboard', builder: (_, __) => const DashboardScreen()),
    GoRoute(path: '/interview', builder: (_, __) => const InterviewScreen()),
    GoRoute(path: '/payment', builder: (_, __) => const PaymentScreen()),
    GoRoute(path: '/installment', builder: (_, __) => const InstallmentScreen()),
    GoRoute(path: '/installment-choose', builder: (_, __) => const InstallmentChooseScreen()),
    GoRoute(path: '/installment-online', builder: (_, __) => const InstallmentOnlineScreen()),
    GoRoute(path: '/pending', builder: (_, __) => const PendingScreen()),
    GoRoute(path: '/activation', builder: (_, __) => const ActivationScreen()),
    GoRoute(path: '/member', builder: (_, __) => const MemberScreen()),
    GoRoute(path: '/settlement', builder: (_, __) => const SettlementScreen()),
    GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
    GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
    GoRoute(path: '/reservations', builder: (_, __) => const ReservationsScreen()),
    GoRoute(path: '/marketplace', builder: (_, __) => const MarketplaceScreen()),
    GoRoute(
      path: '/marketplace/item/:id',
      builder: (_, state) => MarketplaceItemScreen(
        listingId: int.parse(state.pathParameters['id'] ?? '1'),
      ),
    ),
    GoRoute(path: '/marketplace/list', builder: (_, __) => const MarketplaceListScreen()),
  ],
);
