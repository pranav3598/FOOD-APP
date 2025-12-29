import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/details_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/admin_screen.dart';
import '../providers/auth_provider.dart';

class AppRouter {
  final AuthProvider authProvider;
  late final GoRouter router;

  AppRouter(this.authProvider) {
    router = GoRouter(
      refreshListenable: authProvider,
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/details/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return DetailsScreen(id: id);
          },
        ),
        GoRoute(
          path: '/cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/signup',
          builder: (context, state) => const SignUpScreen(),
        ),
        GoRoute(
          path: '/admin',
          builder: (context, state) => const AdminScreen(),
        ),
      ],
      redirect: (BuildContext context, GoRouterState state) {
        final loggedIn = authProvider.isAuthenticated;
        final isAdmin = authProvider.isAdmin;
        
        final loggingIn = state.matchedLocation == '/login';
        final signingUp = state.matchedLocation == '/signup';
        final isAdminRoute = state.matchedLocation == '/admin';

        if (!loggedIn && !loggingIn && !signingUp) {
          return '/login';
        }

        if (loggedIn && (loggingIn || signingUp)) {
          return '/';
        }
        
        if(isAdminRoute && !isAdmin){
          return '/';
        }

        return null;
      },
    );
  }
}
