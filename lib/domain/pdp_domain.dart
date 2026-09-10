import 'product.dart';

class ProductFeature {
  final String label;
  final String icon;

  const ProductFeature({required this.label, required this.icon});
}

class ProductSpec {
  final String label;
  final String value;

  const ProductSpec({required this.label, required this.value});
}

class Review {
  final String author;
  final double rating;
  final String comment;

  const Review({
    required this.author,
    required this.rating,
    required this.comment,
  });
}

class PdpContentDomain {
  final Product product;
  final List<ProductFeature> features;
  final List<ProductSpec> specs;
  final List<String> careTips;
  final List<Review> reviews;

  const PdpContentDomain({
    required this.product,
    required this.features,
    required this.specs,
    required this.careTips,
    required this.reviews,
  });
}
