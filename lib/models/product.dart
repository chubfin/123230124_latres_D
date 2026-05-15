class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.width,
    required this.height,
    required this.depth,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.reviews,
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCode,
    required this.thumbnail,
    required this.images,
  });

  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String? brand;
  final String? sku;
  final double? weight;
  final double? width;
  final double? height;
  final double? depth;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? availabilityStatus;
  final String? returnPolicy;
  final int minimumOrderQuantity;
  final List<ProductReview> reviews;
  final String? createdAt;
  final String? updatedAt;
  final String? barcode;
  final String? qrCode;
  final String thumbnail;
  final List<String> images;

  factory Product.fromJson(Map<String, dynamic> json) {
    final dimensions = json['dimensions'];
    final dimensionMap = dimensions is Map ? dimensions : const {};
    final meta = json['meta'];
    final metaMap = meta is Map ? meta : const {};

    return Product(
      id: _asInt(json['id']),
      title: _asString(json['title']),
      description: _asString(json['description']),
      category: _asString(json['category']),
      price: _asDouble(json['price']),
      discountPercentage: _asDouble(json['discountPercentage']),
      rating: _asDouble(json['rating']),
      stock: _asInt(json['stock']),
      tags: _asStringList(json['tags']),
      brand: _asNullableString(json['brand']),
      sku: _asNullableString(json['sku']),
      weight: _asNullableDouble(json['weight']),
      width: _asNullableDouble(dimensionMap['width']),
      height: _asNullableDouble(dimensionMap['height']),
      depth: _asNullableDouble(dimensionMap['depth']),
      warrantyInformation: _asNullableString(json['warrantyInformation']),
      shippingInformation: _asNullableString(json['shippingInformation']),
      availabilityStatus: _asNullableString(json['availabilityStatus']),
      returnPolicy: _asNullableString(json['returnPolicy']),
      minimumOrderQuantity: _asInt(json['minimumOrderQuantity']),
      reviews: _asReviews(json['reviews']),
      createdAt: _asNullableString(metaMap['createdAt']),
      updatedAt: _asNullableString(metaMap['updatedAt']),
      barcode: _asNullableString(metaMap['barcode']),
      qrCode: _asNullableString(metaMap['qrCode']),
      thumbnail: _asString(json['thumbnail']),
      images: _asStringList(json['images']),
    );
  }

  factory Product.fromMap(Map<dynamic, dynamic> map) {
    return Product(
      id: _asInt(map['id']),
      title: _asString(map['title']),
      description: _asString(map['description']),
      category: _asString(map['category']),
      price: _asDouble(map['price']),
      discountPercentage: _asDouble(map['discountPercentage']),
      rating: _asDouble(map['rating']),
      stock: _asInt(map['stock']),
      tags: _asStringList(map['tags']),
      brand: _asNullableString(map['brand']),
      sku: _asNullableString(map['sku']),
      weight: _asNullableDouble(map['weight']),
      width: _asNullableDouble(map['width']),
      height: _asNullableDouble(map['height']),
      depth: _asNullableDouble(map['depth']),
      warrantyInformation: _asNullableString(map['warrantyInformation']),
      shippingInformation: _asNullableString(map['shippingInformation']),
      availabilityStatus: _asNullableString(map['availabilityStatus']),
      returnPolicy: _asNullableString(map['returnPolicy']),
      minimumOrderQuantity: _asInt(map['minimumOrderQuantity']),
      reviews: _asReviews(map['reviews']),
      createdAt: _asNullableString(map['createdAt']),
      updatedAt: _asNullableString(map['updatedAt']),
      barcode: _asNullableString(map['barcode']),
      qrCode: _asNullableString(map['qrCode']),
      thumbnail: _asString(map['thumbnail']),
      images: _asStringList(map['images']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating': rating,
      'stock': stock,
      'tags': tags,
      'brand': brand,
      'sku': sku,
      'weight': weight,
      'width': width,
      'height': height,
      'depth': depth,
      'warrantyInformation': warrantyInformation,
      'shippingInformation': shippingInformation,
      'availabilityStatus': availabilityStatus,
      'returnPolicy': returnPolicy,
      'minimumOrderQuantity': minimumOrderQuantity,
      'reviews': reviews.map((review) => review.toMap()).toList(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'barcode': barcode,
      'qrCode': qrCode,
      'thumbnail': thumbnail,
      'images': images,
    };
  }

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  String get dimensionsText {
    if (width == null || height == null || depth == null) {
      return '-';
    }

    return '${width!.toStringAsFixed(2)} x '
        '${height!.toStringAsFixed(2)} x '
        '${depth!.toStringAsFixed(2)} cm';
  }

  static String _asString(Object? value) => value?.toString() ?? '';

  static String? _asNullableString(Object? value) {
    if (value == null) {
      return null;
    }

    final text = value.toString();
    return text.isEmpty ? null : text;
  }

  static int _asInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _asDouble(Object? value) {
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double? _asNullableDouble(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value.toString());
  }

  static List<String> _asStringList(Object? value) {
    if (value is Iterable) {
      return value.map((item) => item.toString()).toList();
    }
    return const [];
  }

  static List<ProductReview> _asReviews(Object? value) {
    if (value is Iterable) {
      return value
          .whereType<Map>()
          .map((item) => ProductReview.fromMap(item))
          .toList();
    }
    return const [];
  }
}

class ProductReview {
  const ProductReview({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  final int rating;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  factory ProductReview.fromMap(Map<dynamic, dynamic> map) {
    return ProductReview(
      rating: Product._asInt(map['rating']),
      comment: Product._asString(map['comment']),
      date: Product._asString(map['date']),
      reviewerName: Product._asString(map['reviewerName']),
      reviewerEmail: Product._asString(map['reviewerEmail']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'rating': rating,
      'comment': comment,
      'date': date,
      'reviewerName': reviewerName,
      'reviewerEmail': reviewerEmail,
    };
  }
}
