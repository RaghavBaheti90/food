import 'dart:convert';

class AppSchema {
  final AppMeta app;
  final Tokens tokens;
  final Components components;
  final Screens screens;
  final Data data;
  final Logic logic;
  AppSchema({
    required this.app,
    required this.tokens,
    required this.components,
    required this.screens,
    required this.data,
    required this.logic,
  });

  factory AppSchema.fromJson(Map<String, dynamic> j) => AppSchema(
    app: AppMeta.fromJson(j['app']),
    tokens: Tokens.fromJson(j['tokens']),
    components: Components.fromJson(j['components']),
    screens: Screens.fromJson(j['screens']),
    data: Data.fromJson(j['data']),
    logic: Logic.fromJson(j['logic']),
  );
}

class AppMeta {
  final String id;
  final String name;
  final String theme;
  final Brand brand;
  final TypographyMeta typography;
  final RadiusMeta radius;
  final ShadowMeta shadow;
  final IconsMeta icons;
  final NavigationMeta navigation;
  AppMeta({
    required this.id,
    required this.name,
    required this.theme,
    required this.brand,
    required this.typography,
    required this.radius,
    required this.shadow,
    required this.icons,
    required this.navigation,
  });
  factory AppMeta.fromJson(Map<String, dynamic> j) => AppMeta(
    id: j['id'],
    name: j['name'],
    theme: j['theme'],
    brand: Brand.fromJson(j['brand']),
    typography: TypographyMeta.fromJson(j['typography']),
    radius: RadiusMeta.fromJson(j['radius']),
    shadow: ShadowMeta.fromJson(j['shadow']),
    icons: IconsMeta.fromJson(j['icons']),
    navigation: NavigationMeta.fromJson(j['navigation']),
  );
}

class Brand {
  final String primary,
      primaryDark,
      secondary,
      surface,
      background,
      success,
      warning,
      danger,
      muted;
  Brand({
    required this.primary,
    required this.primaryDark,
    required this.secondary,
    required this.surface,
    required this.background,
    required this.success,
    required this.warning,
    required this.danger,
    required this.muted,
  });
  factory Brand.fromJson(Map<String, dynamic> j) => Brand(
    primary: j['primary'],
    primaryDark: j['primaryDark'],
    secondary: j['secondary'],
    surface: j['surface'],
    background: j['background'],
    success: j['success'],
    warning: j['warning'],
    danger: j['danger'],
    muted: j['muted'],
  );
}

class TypographyMeta {
  final String fontFamily;
  final TypeScale scale;
  final Weights weights;
  TypographyMeta({
    required this.fontFamily,
    required this.scale,
    required this.weights,
  });
  factory TypographyMeta.fromJson(Map<String, dynamic> j) => TypographyMeta(
    fontFamily: j['fontFamily'],
    scale: TypeScale.fromJson(j['scale']),
    weights: Weights.fromJson(j['weights']),
  );
}

class TypeScale {
  final double display, h1, h2, h3, body, caption, overline;
  TypeScale({
    required this.display,
    required this.h1,
    required this.h2,
    required this.h3,
    required this.body,
    required this.caption,
    required this.overline,
  });
  factory TypeScale.fromJson(Map<String, dynamic> j) => TypeScale(
    display: (j['display'] as num).toDouble(),
    h1: (j['h1'] as num).toDouble(),
    h2: (j['h2'] as num).toDouble(),
    h3: (j['h3'] as num).toDouble(),
    body: (j['body'] as num).toDouble(),
    caption: (j['caption'] as num).toDouble(),
    overline: (j['overline'] as num).toDouble(),
  );
}

class Weights {
  final int regular, medium, semibold, bold;
  Weights({
    required this.regular,
    required this.medium,
    required this.semibold,
    required this.bold,
  });
  factory Weights.fromJson(Map<String, dynamic> j) => Weights(
    regular: j['regular'],
    medium: j['medium'],
    semibold: j['semibold'],
    bold: j['bold'],
  );
}

class RadiusMeta {
  final double xs, sm, md, lg, xl, pill;
  RadiusMeta({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.pill,
  });
  factory RadiusMeta.fromJson(Map<String, dynamic> j) => RadiusMeta(
    xs: (j['xs'] as num).toDouble(),
    sm: (j['sm'] as num).toDouble(),
    md: (j['md'] as num).toDouble(),
    lg: (j['lg'] as num).toDouble(),
    xl: (j['xl'] as num).toDouble(),
    pill: (j['pill'] as num).toDouble(),
  );
}

class ShadowMeta {
  final CardShadow card;
  ShadowMeta({required this.card});
  factory ShadowMeta.fromJson(Map<String, dynamic> j) =>
      ShadowMeta(card: CardShadow.fromJson(j['card']));
}

class CardShadow {
  final String color;
  final double blur, spread, y, x;
  CardShadow({
    required this.color,
    required this.blur,
    required this.spread,
    required this.y,
    required this.x,
  });
  factory CardShadow.fromJson(Map<String, dynamic> j) => CardShadow(
    color: j['color'],
    blur: (j['blur'] as num).toDouble(),
    spread: (j['spread'] as num).toDouble(),
    y: (j['y'] as num).toDouble(),
    x: (j['x'] as num).toDouble(),
  );
}

class IconsMeta {
  final Map<String, String> map;
  IconsMeta({required this.map});
  factory IconsMeta.fromJson(Map<String, dynamic> j) => IconsMeta(
    map: (j as Map).map((k, v) => MapEntry(k as String, v as String)),
  );
}

class NavigationMeta {
  final List<TabItem> tabs;
  final List<String> stack;
  NavigationMeta({required this.tabs, required this.stack});
  factory NavigationMeta.fromJson(Map<String, dynamic> j) => NavigationMeta(
    tabs: (j['tabs'] as List).map((e) => TabItem.fromJson(e)).toList(),
    stack: (j['stack'] as List).map((e) => e.toString()).toList(),
  );
}

class TabItem {
  final String id, title, icon, screen;
  TabItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.screen,
  });
  factory TabItem.fromJson(Map<String, dynamic> j) => TabItem(
    id: j['id'],
    title: j['title'],
    icon: j['icon'],
    screen: j['screen'],
  );
}

class Tokens {
  Tokens();
  factory Tokens.fromJson(Map<String, dynamic> j) => Tokens();
}

class Components {
  final Map<String, dynamic> raw;
  Components(this.raw);
  factory Components.fromJson(Map<String, dynamic> j) => Components(j);
}

class Screens {
  final Map<String, dynamic> raw;
  final ScreenDef home,
      browse,
      restaurant,
      dish,
      cart,
      checkout,
      payment,
      track,
      orders,
      favorites,
      history,
      filters,
      profile,
      editProfile,
      success;
  Screens({
    required this.raw,
    required this.home,
    required this.browse,
    required this.restaurant,
    required this.dish,
    required this.cart,
    required this.checkout,
    required this.payment,
    required this.track,
    required this.orders,
    required this.favorites,
    required this.history,
    required this.filters,
    required this.profile,
    required this.editProfile,
    required this.success,
  });
  factory Screens.fromJson(Map<String, dynamic> j) => Screens(
    raw: j,
    home: ScreenDef.fromJson(j['home']),
    browse: ScreenDef.fromJson(j['browse']),
    restaurant: ScreenDef.fromJson(j['restaurant']),
    dish: ScreenDef.fromJson(j['dish']),
    cart: ScreenDef.fromJson(j['cart']),
    checkout: ScreenDef.fromJson(j['checkout']),
    payment: ScreenDef.fromJson(j['payment']),
    track: ScreenDef.fromJson(j['track']),
    orders: ScreenDef.fromJson(j['orders']),
    favorites: ScreenDef.fromJson(j['favorites']),
    history: ScreenDef.fromJson(j['history']),
    filters: ScreenDef.fromJson(j['filters']),
    profile: ScreenDef.fromJson(j['profile']),
    editProfile: ScreenDef.fromJson(j['edit_profile']),
    success: ScreenDef.fromJson(j['success']),
  );
}

class ScreenDef {
  final Map<String, dynamic> cfg;
  ScreenDef(this.cfg);
  factory ScreenDef.fromJson(Map<String, dynamic> j) => ScreenDef(j);
}

class Data {
  final List<Restaurant> nearbyRestaurants;
  final List<Restaurant> allRestaurants;
  final List<Dish> popularDishes;
  final Map<String, RestaurantMenu> restaurants;
  final Map<String, Dish> dishes;
  final List<Order> orders;
  final List<Order> orderHistory;
  final List<String> favorites;
  Data({
    required this.nearbyRestaurants,
    required this.allRestaurants,
    required this.popularDishes,
    required this.restaurants,
    required this.dishes,
    required this.orders,
    required this.orderHistory,
    required this.favorites,
  });
  factory Data.fromJson(Map<String, dynamic> j) {
    final nearby = (j['nearbyRestaurants'] as List)
        .map((e) => Restaurant.fromJson(e))
        .toList();
    final all =
        j['allRestaurants'] is String &&
            (j['allRestaurants'] as String).startsWith('@')
        ? nearby
        : (j['allRestaurants'] as List)
              .map((e) => Restaurant.fromJson(e))
              .toList();
    final dishesMap = (j['dishes'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, Dish.fromJson(v)),
    );
    final pop = (j['popularDishes'] as List)
        .map((e) => Dish.fromJson(e))
        .toList();
    final restMenus = (j['restaurants'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, RestaurantMenu.fromJson(v)),
    );
    final orders = (j['orders'] as List).map((e) => Order.fromJson(e)).toList();
    final history = (j['orderHistory'] as List)
        .map((e) => Order.fromJson(e))
        .toList();
    final favs = (j['favorites'] as List).map((e) => e.toString()).toList();
    return Data(
      nearbyRestaurants: nearby,
      allRestaurants: all,
      popularDishes: pop,
      restaurants: restMenus,
      dishes: dishesMap,
      orders: orders,
      orderHistory: history,
      favorites: favs,
    );
  }
}

class Restaurant {
  final String id, name, image;
  final double rating;
  final String deliveryTime;
  final double distanceKm;
  final String priceLevel;
  final List<String> cuisines;
  Restaurant({
    required this.id,
    required this.name,
    required this.rating,
    required this.deliveryTime,
    required this.distanceKm,
    required this.priceLevel,
    required this.image,
    required this.cuisines,
  });
  factory Restaurant.fromJson(Map<String, dynamic> j) => Restaurant(
    id: j['id'],
    name: j['name'],
    rating: (j['rating'] as num).toDouble(),
    deliveryTime: j['deliveryTime'],
    distanceKm: (j['distanceKm'] as num).toDouble(),
    priceLevel: j['priceLevel'] ?? '',
    image: j['image'],
    cuisines: (j['cuisines'] as List).map((e) => e.toString()).toList(),
  );
}

class RestaurantMenu {
  final String id, name, banner;
  final double rating;
  final String deliveryTime;
  final double distanceKm;
  final String priceLevel;
  final List<String> recommended, salads, burgers;
  RestaurantMenu({
    required this.id,
    required this.name,
    required this.banner,
    required this.rating,
    required this.deliveryTime,
    required this.distanceKm,
    required this.priceLevel,
    required this.recommended,
    required this.salads,
    required this.burgers,
  });
  factory RestaurantMenu.fromJson(Map<String, dynamic> j) => RestaurantMenu(
    id: j['id'],
    name: j['name'],
    banner: j['banner'],
    rating: (j['rating'] as num).toDouble(),
    deliveryTime: j['deliveryTime'],
    distanceKm: (j['distanceKm'] as num).toDouble(),
    priceLevel: j['priceLevel'] ?? '',
    recommended:
        (j['recommended'] as List?)?.map((e) => e.toString()).toList() ?? [],
    salads: (j['salads'] as List?)?.map((e) => e.toString()).toList() ?? [],
    burgers: (j['burgers'] as List?)?.map((e) => e.toString()).toList() ?? [],
  );
}

class Dish {
  final String id, title, image, restaurantId, description;
  final double price, rating;
  final List<String>? tags;
  Dish({
    required this.id,
    required this.title,
    required this.price,
    required this.rating,
    required this.image,
    required this.restaurantId,
    this.description = '',
    this.tags,
  });
  factory Dish.fromJson(Map<String, dynamic> j) => Dish(
    id: j['id'],
    title: j['title'],
    price: (j['price'] as num).toDouble(),
    rating: (j['rating'] as num).toDouble(),
    image: j['image'],
    restaurantId: j['restaurantId'] ?? '',
    description: j['description'] ?? '',
    tags: (j['tags'] as List?)?.map((e) => e.toString()).toList(),
  );
}

class OrderItem {
  final String dishId;
  final int qty;
  final Map<String, dynamic>? options;
  OrderItem({required this.dishId, required this.qty, this.options});
  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
    dishId: j['dishId'],
    qty: j['qty'],
    options: j['options'] as Map<String, dynamic>?,
  );
}

class OrderPrices {
  final double subtotal, delivery, tax, total;
  OrderPrices({
    required this.subtotal,
    required this.delivery,
    required this.tax,
    required this.total,
  });
  factory OrderPrices.fromJson(Map<String, dynamic> j) => OrderPrices(
    subtotal: (j['subtotal'] as num).toDouble(),
    delivery: (j['delivery'] as num).toDouble(),
    tax: (j['tax'] as num).toDouble(),
    total: (j['total'] as num).toDouble(),
  );
}

class Order {
  final String id, status, restaurantId;
  final List<OrderItem> items;
  final OrderPrices prices;
  Order({
    required this.id,
    required this.status,
    required this.restaurantId,
    required this.items,
    required this.prices,
  });
  factory Order.fromJson(Map<String, dynamic> j) => Order(
    id: j['id'],
    status: j['status'],
    restaurantId: j['restaurantId'],
    items: (j['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
    prices: OrderPrices.fromJson(j['prices']),
  );
}

class Logic {
  final ActionsMap actions;
  final Pricing pricing;
  Logic({required this.actions, required this.pricing});
  factory Logic.fromJson(Map<String, dynamic> j) => Logic(
    actions: ActionsMap.fromJson(j['actions']),
    pricing: Pricing.fromJson(j['pricing']),
  );
}

class ActionsMap {
  final Map<String, ActionDef> map;
  ActionsMap({required this.map});
  factory ActionsMap.fromJson(Map<String, dynamic> j) => ActionsMap(
    map: (j as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, ActionDef.fromJson(v)),
    ),
  );
}

class ActionDef {
  final String type;
  final String? to;
  final Map<String, dynamic>? payload;
  ActionDef({required this.type, this.to, this.payload});
  factory ActionDef.fromJson(Map<String, dynamic> j) => ActionDef(
    type: j['type'],
    to: j['to'],
    payload: j['payload'] as Map<String, dynamic>?,
  );
}

class Pricing {
  final String currency, format;
  final double taxRate, deliveryBase, serviceFee;
  final List<Discount> discounts;
  Pricing({
    required this.currency,
    required this.format,
    required this.taxRate,
    required this.deliveryBase,
    required this.serviceFee,
    required this.discounts,
  });
  factory Pricing.fromJson(Map<String, dynamic> j) => Pricing(
    currency: j['currency'],
    format: j['format'],
    taxRate: (j['taxRate'] as num).toDouble(),
    deliveryBase: (j['deliveryBase'] as num).toDouble(),
    serviceFee: (j['serviceFee'] as num).toDouble(),
    discounts: (j['discounts'] as List)
        .map((e) => Discount.fromJson(e))
        .toList(),
  );
}

class Discount {
  final String code, type;
  final double value;
  Discount({required this.code, required this.type, required this.value});
  factory Discount.fromJson(Map<String, dynamic> j) => Discount(
    code: j['code'],
    type: j['type'],
    value: (j['value'] as num).toDouble(),
  );
}
