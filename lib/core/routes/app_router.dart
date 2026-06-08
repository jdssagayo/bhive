import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bhive/core/routes/route_names.dart';
import 'package:bhive/presentation/screens/splash/splash_screen.dart';
import 'package:bhive/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:bhive/presentation/screens/auth/login_screen.dart';
import 'package:bhive/presentation/screens/auth/register_screen.dart';
import 'package:bhive/presentation/screens/auth/role_selection_screen.dart';
import 'package:bhive/presentation/screens/auth/forgot_password_screen.dart';
import 'package:bhive/presentation/screens/tenant/home_screen.dart';
import 'package:bhive/presentation/screens/tenant/explore_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  redirect: (context, state) {
    // Check if user is logged in
    final session = Supabase.instance.client.auth.currentSession;
    final isLoggedIn = session != null;

    final isAuthRoute = state.matchedLocation == RouteNames.login ||
        state.matchedLocation == RouteNames.register ||
        state.matchedLocation == RouteNames.roleSelection ||
        state.matchedLocation == RouteNames.forgotPassword ||
        state.matchedLocation == RouteNames.splash ||
        state.matchedLocation == RouteNames.onboarding;

    // If logged in and trying to go to auth screen → redirect to home
    if (isLoggedIn && isAuthRoute) {
      return RouteNames.tenantHome;
    }

    // If not logged in and trying to go to protected screen → redirect to login
    if (!isLoggedIn && !isAuthRoute) {
      return RouteNames.login;
    }

    return null;
  },
  routes: [
    // --- General ---
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),

    // --- Auth ---
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.register,
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: RouteNames.roleSelection,
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: RouteNames.forgotPassword,
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    // --- Tenant ---
    GoRoute(
      path: RouteNames.tenantHome,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RouteNames.tenantExplore,
      builder: (context, state) => const ExploreScreen(),
    ),
    GoRoute(
      path: RouteNames.tenantListingDetail,
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return Placeholder(child: Text("Listing Detail: $id"));
      },
    ),

    // --- Landlord ---
    GoRoute(
      path: RouteNames.landlordDashboard,
      builder: (context, state) =>
          const Placeholder(child: Text("Landlord Dashboard")),
    ),

    // --- Admin ---
    GoRoute(
      path: RouteNames.adminDashboard,
      builder: (context, state) =>
          const Placeholder(child: Text("Admin Dashboard")),
    ),

    // --- Shared ---
    GoRoute(
      path: RouteNames.profile,
      builder: (context, state) =>
          const Placeholder(child: Text("Profile Screen")),
    ),
    GoRoute(
      path: RouteNames.notifications,
      builder: (context, state) =>
          const Placeholder(child: Text("Notifications Screen")),
    ),
    GoRoute(
      path: RouteNames.settings,
      builder: (context, state) =>
          const Placeholder(child: Text("Settings Screen")),
    ),
  ],
);