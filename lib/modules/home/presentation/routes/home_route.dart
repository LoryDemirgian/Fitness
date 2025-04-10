import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';

class HomeRoute {
  static const String name = '/home';
  static GoRoute route = GoRoute(
    path: name,
    redirect: (context, state) {
      if (!CacheStorageServices().hasToken) return LoginRoute.name;
      return null;
    },
    builder: (context, state) => const HomeScreen(),
  );
}
