/// Slugs de las listas de productos curadas desde el panel de administración.
///
/// Se mantienen como constantes porque los tres sitios que las usan (semilla,
/// endpoint de curaduría y feed de la home) deben escribirlas igual.
abstract final class CuratedShelfSlugs {
  /// Novedades de la home.
  static const novedades = 'novedades';

  /// Más vendidos de la home.
  static const masVendidos = 'mas_vendidos';

  /// Recomendaciones "Amor Patónico" de la página de favoritos.
  static const favoritos = 'favoritos';

  /// Los tres slugs conocidos, en el orden en que los muestra el panel.
  static const all = [novedades, masVendidos, favoritos];

  /// `true` si [slug] es una lista curada válida.
  static bool isKnown(String slug) => all.contains(slug);
}
