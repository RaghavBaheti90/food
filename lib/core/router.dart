import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/browse.dart';
import 'package:food_demo/ui/screens/cart.dart';
import 'package:food_demo/ui/screens/checkout.dart';
import 'package:food_demo/ui/screens/dish.dart';
import 'package:food_demo/ui/screens/edit_profile.dart';
import 'package:food_demo/ui/screens/favorites.dart';
import 'package:food_demo/ui/screens/filters.dart';
import 'package:food_demo/ui/screens/history.dart';
import 'package:food_demo/ui/screens/home.dart';
import 'package:food_demo/ui/screens/orders.dart';
import 'package:food_demo/ui/screens/payment.dart';
import 'package:food_demo/ui/screens/profile.dart';
import 'package:food_demo/ui/screens/restaurant.dart';
import 'package:food_demo/ui/screens/success.dart';
import 'package:food_demo/ui/screens/track.dart';

// Simple central route factory for pushNamed calls.
Route<dynamic>? buildRoute(RouteSettings settings) {
  final args = settings.arguments;
  switch (settings.name) {
    case RestaurantScreen.route:
      return MaterialPageRoute(
        builder: (_) => RestaurantScreen(restaurantId: args as String),
      );
    case DishScreen.route:
      final map = args as Map<String, dynamic>;
      return MaterialPageRoute(
        builder: (_) => DishScreen(dishId: map['dishId'] as String),
      );
    case CartScreen.route:
      return MaterialPageRoute(builder: (_) => const CartScreen());
    case CheckoutScreen.route:
      return MaterialPageRoute(builder: (_) => const CheckoutScreen());
    case PaymentScreen.route:
      return MaterialPageRoute(builder: (_) => const PaymentScreen());
    case TrackScreen.route:
      final orderId = args as String?;
      return MaterialPageRoute(builder: (_) => TrackScreen(orderId: orderId));
    case OrdersScreen.route:
      return MaterialPageRoute(builder: (_) => const OrdersScreen());
    case FavoritesScreen.route:
      return MaterialPageRoute(builder: (_) => const FavoritesScreen());
    case HistoryScreen.route:
      return MaterialPageRoute(builder: (_) => const HistoryScreen());
    case FiltersScreen.route:
      return MaterialPageRoute(builder: (_) => const FiltersScreen());
    case ProfileScreen.route:
      return MaterialPageRoute(builder: (_) => const ProfileScreen());
    case EditProfileScreen.route:
      return MaterialPageRoute(builder: (_) => const EditProfileScreen());
    case SuccessScreen.route:
      return MaterialPageRoute(builder: (_) => const SuccessScreen());
    default:
      return null;
  }
}

// RootScaffold with BottomNavigation + nested navigators for each tab.
class RootScaffold extends StatefulWidget {
  const RootScaffold({super.key});
  @override
  State<RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends State<RootScaffold> {
  int _index = 0;
  final _keys = List.generate(5, (_) => GlobalKey<NavigatorState>());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final canPop = _keys[_index].currentState?.canPop() ?? false;
        if (canPop) {
          _keys[_index].currentState?.pop();
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            _TabStack(navigatorKey: _keys[0], child: const HomeScreen()),
            _TabStack(navigatorKey: _keys[1], child: const BrowseScreen()),
            _TabStack(navigatorKey: _keys[2], child: const OrdersScreen()),
            _TabStack(navigatorKey: _keys[3], child: const FavoritesScreen()),
            _TabStack(navigatorKey: _keys[4], child: const ProfileScreen()),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        floatingActionButton: _index == 0
            ? FloatingActionButton.extended(
                onPressed: () =>
                    _keys[_index].currentState?.pushNamed(CartScreen.route),
                icon: const Icon(Icons.shopping_bag),
                label: const Text('Cart'),
              )
            : null,
      ),
    );
  }
}

class _TabStack extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;
  const _TabStack({required this.navigatorKey, required this.child});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => child),
    );
  }
}
