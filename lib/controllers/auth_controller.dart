import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  AuthController(this._authService);

  final AuthService _authService;

  final username = ''.obs;
  final isLoading = false.obs;

  bool get isLoggedIn => username.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    username.value = _authService.username ?? '';
  }

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    isLoading.value = true;
    final isValid = await _authService.login(
      username: username,
      password: password,
    );
    isLoading.value = false;

    if (isValid) {
      this.username.value = username.trim();
    }

    return isValid;
  }

  Future<String?> register({
    required String username,
    required String password,
  }) async {
    isLoading.value = true;
    final errorMessage = await _authService.register(
      username: username,
      password: password,
    );
    isLoading.value = false;

    if (errorMessage == null) {
      this.username.value = username.trim();
    }

    return errorMessage;
  }

  Future<void> logout() async {
    await _authService.logout();
    username.value = '';
    Get.offAllNamed(AppRoutes.welcome);
  }
}
