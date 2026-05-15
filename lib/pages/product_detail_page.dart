import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../models/product.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final _cartController = Get.find<CartController>();
  late final Product product;
  late int _quantity;

  @override
  void initState() {
    super.initState();
    product = Get.arguments as Product;
    _quantity = 0;
  }

  void _decrementQuantity() {
    if (_quantity <= 0) {
      return;
    }

    setState(() {
      _quantity--;
    });
  }

  void _incrementQuantity() {
    if (_quantity >= product.stock) {
      return;
    }

    setState(() {
      _quantity++;
    });
  }

  Future<void> _addToCart() async {
    if (_quantity <= 0 || product.stock <= 0) {
      return;
    }

    final totalQuantity = await _cartController.addToCart(
      product: product,
      quantity: _quantity,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _quantity = 0;
    });

    Get.defaultDialog(
      title: 'Berhasil',
      middleText: '${product.title} masuk ke cart.\nTotal qty: $totalQuantity',
      textConfirm: 'OK',
      confirmTextColor: Colors.white,
      buttonColor: Colors.pink,
      onConfirm: Get.back,
      radius: 8,
    );
  }

  bool get _canAddToCart {
    return product.stock > 0 && _quantity > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('Detail Produk'),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 12,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              _QuantityStepper(
                quantity: _quantity,
                stock: product.stock,
                onMinus: _decrementQuantity,
                onPlus: _incrementQuantity,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _canAddToCart ? _addToCart : null,
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: const Text(
                      'Add to Cart',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          _ProductImage(product: product),
          const SizedBox(height: 18),
          Text(
            product.title,
            style: const TextStyle(
              color: Color(0xFF3B1D29),
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _InfoChip(text: product.category),
              if (product.brand != null) _InfoChip(text: product.brand!),
              _InfoChip(text: 'Rating ${product.rating.toStringAsFixed(1)}'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  product.formattedPrice,
                  style: const TextStyle(
                    color: Colors.pink,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '${product.discountPercentage.toStringAsFixed(1)}% off',
                style: const TextStyle(
                  color: Color(0xFF00866E),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            product.description,
            style: const TextStyle(
              color: Color(0xFF624151),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 22),
          _SectionTitle(title: 'Informasi Produk'),
          const SizedBox(height: 10),
          _DetailTable(
            rows: [
              _DetailRow('ID Produk', product.id.toString()),
              _DetailRow('User Login', _cartController.username),
              _DetailRow('Kategori', product.category),
              _DetailRow('Brand', product.brand ?? '-'),
              _DetailRow('SKU', product.sku ?? '-'),
              _DetailRow('Harga', product.formattedPrice),
              _DetailRow(
                'Diskon',
                '${product.discountPercentage.toStringAsFixed(2)}%',
              ),
              _DetailRow('Rating', product.rating.toStringAsFixed(2)),
              _DetailRow('Stock / Total Qty', product.stock.toString()),
              _DetailRow(
                'Minimum Order',
                product.minimumOrderQuantity.toString(),
              ),
              _DetailRow(
                'Berat',
                product.weight == null ? '-' : '${product.weight} kg',
              ),
              _DetailRow('Dimensi', product.dimensionsText),
              _DetailRow('Garansi', product.warrantyInformation ?? '-'),
              _DetailRow('Pengiriman', product.shippingInformation ?? '-'),
              _DetailRow('Status', product.availabilityStatus ?? '-'),
              _DetailRow('Return Policy', product.returnPolicy ?? '-'),
              _DetailRow('Barcode', product.barcode ?? '-'),
              _DetailRow('QR Code', product.qrCode ?? '-'),
              _DetailRow('Dibuat', product.createdAt ?? '-'),
              _DetailRow('Diupdate', product.updatedAt ?? '-'),
              _DetailRow(
                'Tags',
                product.tags.isEmpty ? '-' : product.tags.join(', '),
              ),
            ],
          ),
          if (product.qrCode != null) ...[
            const SizedBox(height: 22),
            _SectionTitle(title: 'QR Produk'),
            const SizedBox(height: 10),
            _QrCodeCard(url: product.qrCode!),
          ],
          if (product.reviews.isNotEmpty) ...[
            const SizedBox(height: 22),
            _SectionTitle(title: 'Review Produk'),
            const SizedBox(height: 10),
            for (final review in product.reviews) _ReviewCard(review: review),
          ],
        ],
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final images = product.images.isEmpty
        ? [product.thumbnail]
        : product.images;

    return SizedBox(
      height: 280,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(
              images[index],
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(
                  Icons.image_not_supported_rounded,
                  color: Colors.pink,
                  size: 48,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.stock,
    required this.onMinus,
    required this.onPlus,
  });

  final int quantity;
  final int stock;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE4EE),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Kurangi quantity',
            onPressed: quantity > 0 ? onMinus : null,
            icon: const Icon(Icons.remove_rounded),
            color: Colors.pink,
          ),
          SizedBox(
            width: 34,
            child: Text(
              quantity.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF4A2131),
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Tambah quantity',
            onPressed: quantity < stock ? onPlus : null,
            icon: const Icon(Icons.add_rounded),
            color: Colors.pink,
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE4EE),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.pink,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF4A2131),
        fontSize: 18,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _DetailTable extends StatelessWidget {
  const _DetailTable({required this.rows});

  final List<_DetailRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          for (var index = 0; index < rows.length; index++)
            _DetailTableRow(
              label: rows[index].label,
              value: rows[index].value,
              showDivider: index != rows.length - 1,
            ),
        ],
      ),
    );
  }
}

class _DetailTableRow extends StatelessWidget {
  const _DetailTableRow({
    required this.label,
    required this.value,
    required this.showDivider,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: Color(0xFFFFE4EE)))
            : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 124,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF9B7181),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF4A2131),
                fontSize: 13,
                height: 1.3,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QrCodeCard extends StatelessWidget {
  const _QrCodeCard({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Image.network(
            url,
            width: 82,
            height: 82,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 82,
              height: 82,
              color: const Color(0xFFFFE4EE),
              child: const Icon(
                Icons.qr_code_2_rounded,
                color: Colors.pink,
                size: 44,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'QR code dari meta produk DummyJSON.',
              style: TextStyle(
                color: Color(0xFF624151),
                fontSize: 14,
                height: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final ProductReview review;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  review.reviewerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF4A2131),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB300),
                size: 18,
              ),
              Text(
                review.rating.toString(),
                style: const TextStyle(
                  color: Color(0xFF7A4C5D),
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            review.reviewerEmail,
            style: const TextStyle(color: Color(0xFF9B7181), fontSize: 12),
          ),
          const SizedBox(height: 10),
          Text(
            review.comment,
            style: const TextStyle(
              color: Color(0xFF624151),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            review.date,
            style: const TextStyle(color: Color(0xFF9B7181), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _DetailRow {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;
}
