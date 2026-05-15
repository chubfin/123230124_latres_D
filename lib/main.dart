import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bindings/app_binding.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/auth_service.dart';
import 'services/cart_service.dart';
import 'services/product_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  final cartBox = await Hive.openBox(CartService.boxName);

  // Shared Preferences
  final preferences = await SharedPreferences.getInstance();

  // Auth Service
  final authService = AuthService(preferences);
  final cartService = CartService(cartBox);
  final productService = ProductService();

  runApp(
    VeloraApp(
      authService: authService,
      cartService: cartService,
      productService: productService,
    ),
  );
}

class VeloraApp extends StatelessWidget {
  const VeloraApp({
    super.key,
    required this.authService,
    required this.cartService,
    required this.productService,
  });

  final AuthService authService;
  final CartService cartService;
  final ProductService productService;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pink Shop',
      initialBinding: AppBinding(
        authService: authService,
        cartService: cartService,
        productService: productService,
      ),
      initialRoute: authService.isLoggedIn ? AppRoutes.home : AppRoutes.welcome,
      getPages: AppPages.pages,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          primary: Colors.pink,
          secondary: Colors.pinkAccent,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink,
            foregroundColor: Colors.white,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFF3F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.pink, width: 1.4),
          ),
        ),
      ),
    );
  }
}
