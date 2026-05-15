import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:toko_123230123_latres_d/main.dart';
import 'package:toko_123230123_latres_d/services/auth_service.dart';
import 'package:toko_123230123_latres_d/services/cart_service.dart';
import 'package:toko_123230123_latres_d/services/product_service.dart';

void main() {
  testWidgets('shows welcome page first', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final authService = AuthService(preferences);

    await tester.pumpWidget(
      VeloraApp(
        authService: authService,
        cartService: CartService.memory(),
        productService: ProductService(),
      ),
    );

    expect(find.text('Welcome to Pink Shop'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
}
