import 'package:get/get.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductController extends GetxController {
  ProductController(this._productService);

  final ProductService _productService;

  final products = <Product>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      products.value = await _productService.fetchProducts();
    } catch (_) {
      errorMessage.value =
          'Produk belum bisa dimuat. Pastikan koneksi internet aktif.';
    } finally {
      isLoading.value = false;
    }
  }
}
