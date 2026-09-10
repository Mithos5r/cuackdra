import 'product.dart';

class NewsArticle {
  final String id;
  final String title;
  final String excerpt;
  final String category;
  final String imageUrl;
  final String date;

  const NewsArticle({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.category,
    required this.imageUrl,
    required this.date,
  });
}

class HomeContentDomain {
  final List<Product> novedades;
  final List<Product> masVendidos;
  final List<NewsArticle> cuackticias;

  const HomeContentDomain({
    required this.novedades,
    required this.masVendidos,
    required this.cuackticias,
  });
}
