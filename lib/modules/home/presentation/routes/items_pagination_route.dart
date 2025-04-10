import 'package:gymify/modules/home/presentation/screens/items_pagination_screen.dart';
import 'package:go_router/go_router.dart';

class ItemsPaginationRoute {
  static const String name = '/items_pagination';
  static GoRoute route = GoRoute(
    path: name,
    builder: (context, state) => const ItemsPaginationScreen(),
  );
}
