import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/chat/chat_screen.dart';
import '../screens/domain_selection.dart';
import '../screens/food/location_selection.dart';
import '../screens/food/restaurant_selection.dart';
import '../screens/food/menu_display.dart';
import '../screens/splash/splash_screen.dart';

class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final currentPath = state.uri.path;
      
      // If user is not authenticated and trying to access protected routes
      if (!authProvider.isAuthenticated && 
          (currentPath == '/chat' || currentPath == '/domain-selection' || 
           currentPath == '/location-selection' || currentPath == '/restaurant-selection' || 
           currentPath == '/menu-display')) {
        return '/login';
      }
      
      // If user is authenticated and on auth screens, redirect to domain selection
      if (authProvider.isAuthenticated && 
          (currentPath == '/login' || currentPath == '/signup' || currentPath == '/splash')) {
        return '/domain-selection';
      }
      
      // If user is authenticated and trying to access chat without domain, redirect to domain selection
      if (authProvider.isAuthenticated && currentPath == '/chat' && 
          state.uri.queryParameters['domain'] == null) {
        return '/domain-selection';
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/domain-selection',
        builder: (context, state) => const DomainSelectionScreen(),
      ),
          GoRoute(
            path: '/chat',
            builder: (context, state) {
              final selectedDomain = state.uri.queryParameters['domain'];
              return ChatScreen(selectedDomain: selectedDomain);
            },
          ),
          GoRoute(
            path: '/location-selection',
            builder: (context, state) => const LocationSelectionScreen(),
          ),
          GoRoute(
            path: '/restaurant-selection',
            builder: (context, state) {
              final selectedLocation = state.uri.queryParameters['location'];
              return RestaurantSelectionScreen(selectedLocation: selectedLocation);
            },
          ),
          GoRoute(
            path: '/menu-display',
            builder: (context, state) {
              final selectedRestaurant = state.uri.queryParameters['restaurant'];
              return MenuDisplayScreen(selectedRestaurant: selectedRestaurant);
            },
          ),
    ],
  );

  static GoRouter get router => _router;
}
