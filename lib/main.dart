import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/json_loader.dart';
import 'core/models.dart';
import 'core/theme.dart';
import 'core/router.dart';
import 'state/app_state.dart';
import 'state/cart_state.dart';
import 'state/favorites_state.dart';
import 'state/orders_state.dart';
import 'state/filters_state.dart';
import 'state/profile_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final schema = await SchemaLoader.loadFromAsset('assets/schema.json');
  runApp(FoodlyApp(schema: schema));
}

class FoodlyApp extends StatelessWidget {
  final AppSchema schema;
  const FoodlyApp({super.key, required this.schema});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AppSchema>.value(value: schema),
        ChangeNotifierProvider(create: (_) => AppState(schema)),
        ChangeNotifierProvider(
          create: (_) => CartState(schema.logic as Pricing),
        ),
        ChangeNotifierProvider(create: (_) => FavoritesState(schema.data)),
        ChangeNotifierProvider(create: (_) => OrdersState(schema.data)),
        ChangeNotifierProvider(
          create: (_) => FiltersState(schema.screens.filters),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileState(schema.screens.profile),
        ),
      ],
      child: MaterialApp(
        title: schema.app.name,
        theme: buildTheme(schema.app),
        home: RootScaffold(),
        onGenerateRoute: (settings) => buildRoute(settings),
      ),
    );
  }
}
