import 'dart:io';

/// Convenciones que verifica [checkPresentationStructure]:
///
/// 1. Un archivo `*_content.dart` de la raíz de una sección (la pantalla
///    principal) no declara widgets privados (`class _X`). Los widgets
///    independientes viven en `<seccion>/section/widgets/`.
/// 2. Un archivo `*_content.dart` tampoco declara clases widget *públicas*
///    (excepto la propia pantalla `*Content`): son widgets de sección.
/// 3. Un mismo nombre de clase no se repite en dos secciones distintas: si el
///    widget es compartido debe moverse a `presentation/commons/`.
/// 4. Un nombre de clase público no puede definirse en una sección si ya
///    existe en `presentation/commons/`.
/// 5. Un método privado dentro de un `*_content.dart` no debe construir un
///    árbol widget de más de [_maxInlineWidgetMethodLines] líneas: se extrae a
///    `<seccion>/section/widgets/`.

const _maxInlineWidgetMethodLines = 60;

final _classPattern = RegExp(r'\bclass\s+([A-Za-z_][A-Za-z0-9_]*)');
final _isStateClass = RegExp(r'State$');

/// Ejecuta las tres reglas sobre `root` (por defecto `lib/presentation`) y
/// devuelve la lista de incumplimientos (vacía si todo cumple).
List<String> checkPresentationStructure({String root = 'lib/presentation'}) {
  final violations = <String>[];
  final rootDir = Directory(root);
  if (!rootDir.existsSync()) return violations;

  final sectionFiles = <String, List<File>>{};
  final commonsFiles = <File>[];

  for (final entity in rootDir.listSync(followLinks: false)) {
    if (entity is! Directory) continue;
    final sectionName = entity.uri.pathSegments.last;
    final files = entity
        .listSync(recursive: true, followLinks: false)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .toList();
    if (sectionName == 'commons') {
      commonsFiles.addAll(files);
    } else {
      sectionFiles[sectionName] = files;
    }
  }

  final commonsNames = <String>{};
  for (final file in commonsFiles) {
    commonsNames.addAll(_classNames(file));
  }

  String relativePath(File file) => file.path.substring(root.length + 1);

  final definitions = <String, Map<String, File>>{};
  for (final entry in sectionFiles.entries) {
    final section = entry.key;
    final sectionDir = Directory('$root/$section');
    for (final file in entry.value) {
      final fileName = file.path.split(Platform.pathSeparator).last;
      final isRootContent =
          file.parent.path == sectionDir.path &&
          fileName.endsWith('_content.dart');

      for (final className in _classNames(file)) {
        if (isRootContent &&
            className.startsWith('_') &&
            !_isStateClass.hasMatch(className)) {
          violations.add(
            '[$section] Widget privado `$className` en la pantalla '
            '`${relativePath(file)}`: mueve el widget a `<seccion>/section/widgets/`.',
          );
        }
        if (isRootContent &&
            !className.startsWith('_') &&
            !className.endsWith('Content') &&
            !_isStateClass.hasMatch(className)) {
          violations.add(
            '[$section] Clase widget pública `$className` definida en la pantalla '
            '`${relativePath(file)}`: muévela a `<seccion>/section/widgets/`.',
          );
        }
        if (commonsNames.contains(className) && !className.startsWith('_')) {
          violations.add(
            '[$section] La clase pública `$className` de ${relativePath(file)} '
            'ya existe en `presentation/commons/`: úsala desde commons, no la dupliques.',
          );
        }
        definitions.putIfAbsent(className, () => {})[section] = file;
      }

      _checkInlineWidgetHelpers(file, section, relativePath(file), violations);
    }
  }

  for (final entry in definitions.entries) {
    final className = entry.key;
    final sections = entry.value;
    if (sections.length > 1) {
      final locations = sections.entries
          .map((e) => '${e.key}/${relativePath(e.value)}')
          .join(', ');
      violations.add(
        'La clase `$className` está definida en varias secciones ($locations). '
        'Si es un widget compartido, muévela a `presentation/commons/`.',
      );
    }
  }

  return violations;
}

Set<String> _classNames(File file) {
  final content = file.readAsStringSync();
  return _classPattern.allMatches(content).map((m) => m.group(1)!).toSet();
}

/// Detecta en `*_content.dart` métodos privados que devuelven `Widget` con un
/// cuerpo demasiado largo (heurística por balance de llaves).
void _checkInlineWidgetHelpers(
  File file,
  String section,
  String relativePath,
  List<String> violations,
) {
  if (!file.path.endsWith('_content.dart')) return;

  final helperPattern = RegExp(r'^Widget\s+(_[A-Za-z_][A-Za-z0-9_]*)\s*\(');
  final lines = file.readAsStringSync().split('\n');

  for (var i = 0; i < lines.length; i++) {
    final match = helperPattern.firstMatch(lines[i].trim());
    if (match == null) continue;
    final helperName = match.group(1)!;

    var depth = 0;
    var sawBrace = false;
    var end = i;
    for (var j = i; j < lines.length; j++) {
      for (final ch in lines[j].split('')) {
        if (ch == '{') {
          depth++;
          sawBrace = true;
        } else if (ch == '}') {
          depth--;
        }
      }
      if (sawBrace && depth <= 0) {
        end = j;
        break;
      }
    }

    final bodyLines = end - i + 1;
    if (bodyLines > _maxInlineWidgetMethodLines) {
      violations.add(
        '[$section] El helper de widget `$helperName` '
        '($bodyLines líneas) en `$relativePath` supera el límite '
        '`$_maxInlineWidgetMethodLines`: extrae a `<seccion>/section/widgets/`.',
      );
    }
    i = end;
  }
}

void main(List<String> args) {
  final root = args.isNotEmpty ? args.first : 'lib/presentation';
  final violations = checkPresentationStructure(root: root);
  if (violations.isEmpty) {
    stdout.writeln('OK: la estructura de `$root` cumple las convenciones.');
    return;
  }
  stdout.writeln('Violaciones de convenciones en `$root`:');
  for (final v in violations) {
    stdout.writeln('  - $v');
  }
  exitCode = 1;
}
