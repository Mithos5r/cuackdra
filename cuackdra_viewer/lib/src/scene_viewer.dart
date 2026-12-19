import 'package:material_ui/material_ui.dart';
import 'package:flutter_scene/scene.dart' hide Material;
import 'package:vector_math/vector_math.dart' as vm;

import 'framing.dart';
import 'scene_loader.dart';

/// Visor 3D reutilizable.
///
/// No conoce el tema, los colores de marca ni los textos de la app que lo
/// hospeda: todo entra por parámetro, con valores por defecto neutros. Así lo
/// usan el storefront (gradiente pastel, `AppLocalizations`) y el panel de
/// administración (fondo plano, textos de un diálogo) sin duplicar el código de
/// la escena, los gestos ni los controles.
///
/// La cámara se encuadra sobre los límites reales del modelo una vez que este
/// está realizado ([cameraFramingNode]), de modo que sirve igual para un pato de
/// 5 MB que para una figura de 30 cm: no hay distancias fijas que ajustar.
class SceneViewer extends StatefulWidget {
  const SceneViewer({
    super.key,
    required this.loader,
    required this.unavailableText,
    this.height = 340,
    this.autoRotate = true,
    this.degreesPerSecond = 8,
    this.margin = EdgeInsets.zero,
    this.borderRadius = 28,
    this.backgroundColors,
    this.hintText,
    this.foregroundColor,
    this.framingMargin = 1.25,
    this.pauseLabel,
    this.playLabel,
    this.resetLabel,
  });

  /// De dónde sale la escena.
  final SceneLoader loader;

  /// Alto del visor.
  final double height;

  /// Si el modelo gira solo al aparecer.
  final bool autoRotate;

  /// Velocidad de la rotación automática, en grados por segundo.
  final double degreesPerSecond;

  /// Margen exterior del contenedor.
  final EdgeInsetsGeometry margin;

  final double borderRadius;

  /// Colores del degradado de fondo. `null` para fondo plano.
  final List<Color>? backgroundColors;

  /// Texto de la píldora de ayuda. `null` para ocultarla.
  final String? hintText;

  /// Texto del estado de error. Lo aporta la app que lo hospeda, para que el
  /// paquete no fije ni el idioma ni el tono.
  final String unavailableText;

  /// Color de los iconos y textos sobre el fondo del visor.
  final Color? foregroundColor;

  /// Holgura al encuadrar el modelo. Mayor = más aire alrededor.
  final double framingMargin;

  /// Etiquetas accesibles de los controles. Las aporta la app que hospeda el
  /// visor para no fijar idioma en este paquete; `null` oculta el tooltip.
  final String? pauseLabel;
  final String? playLabel;
  final String? resetLabel;

  @override
  State<SceneViewer> createState() => _SceneViewerState();
}

class _SceneViewerState extends State<SceneViewer> {
  /// Cuántos frames se espera a que la geometría se realizó antes de rendirse y
  /// dejar la cámara de servicio.
  static const int _maxFramingAttempts = 4;

  final Scene _scene = Scene();

  vm.Quaternion _manual = vm.Quaternion.identity();
  PerspectiveCamera? _camera;
  Object? _error;
  bool _ready = false;
  bool _spinning = true;
  bool _framingScheduled = false;

  _ModelSpin? _spin;
  List<Node> _meshNodes = <Node>[];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant SceneViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.loader != widget.loader) {
      _reset();
      _load();
    } else if (oldWidget.autoRotate != widget.autoRotate) {
      _spinning = widget.autoRotate;
      _applySpin();
    }
  }

  void _reset() {
    _spin = null;
    _meshNodes = <Node>[];
    _camera = null;
    _error = null;
    _ready = false;
    _framingScheduled = false;
    _manual = vm.Quaternion.identity();
  }

  Future<void> _load() async {
    try {
      final model = await widget.loader.load();
      final spin = _ModelSpin(
        degreesPerSecond: widget.degreesPerSecond,
        spinning: _spinning,
      );
      _spin = spin;
      model.addComponent(spin);
      _scene.add(model);
      _meshNodes = model.meshNodes.toList(growable: false);
      _scene.highlightStyle.thickness = 3.5;
      if (mounted) setState(() => _ready = true);
      _scheduleFraming(model);
    } catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  /// Encuadra la cámara en cuanto el modelo esté realizado.
  ///
  /// Los límites salen de [Node.combinedWorldBounds], que se calcula recorriendo
  /// el grafo de nodos; se pide después de insertarlo en la escena para que
  /// `globalTransform` ya esté aplicado. El post-frame callback cubre el caso de
  /// geometría que aún no se ha realizado, reintentando unos pocos frames.
  void _scheduleFraming(Node model, [int attempt = 0]) {
    if (_framingScheduled) return;
    _framingScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _framingScheduled = false;
      final camera = cameraFramingNode(model, margin: widget.framingMargin);
      if (camera == null) {
        // Geometría todavía no realizada: un frame más, hasta un tope para no
        // quedar en bucle con un modelo que no reporta límites.
        if (attempt < _maxFramingAttempts) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _scheduleFraming(model, attempt + 1),
          );
        }
        return;
      }
      if (mounted) setState(() => _camera = camera);
    });
  }

  void _setHighlight(bool enabled) {
    if (_meshNodes.isEmpty) return;
    final color = enabled ? vm.Vector4(1.0, 0.35, 0.0, 1.0) : null;
    for (final node in _meshNodes) {
      node.highlightColor = color;
    }
  }

  void _applySpin() {
    final spin = _spin;
    if (spin == null) return;
    spin.spinning = _spinning;
    spin.manual = _manual * spin.manual;
    _manual = vm.Quaternion.identity();
  }

  void _toggleSpin() {
    setState(() {
      _spinning = !_spinning;
      _applySpin();
    });
  }

  void _resetView() {
    setState(() {
      _spin?.reset();
      _manual = vm.Quaternion.identity();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.backgroundColors;
    final background = colors == null || colors.length < 2
        ? null
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          );
    final foreground = widget.foregroundColor;

    return Container(
      height: widget.height,
      margin: widget.margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        gradient: background,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (_error != null)
            _ViewerMessage(text: widget.unavailableText, color: foreground)
          else if (_ready)
            LayoutBuilder(
              builder: (context, constraints) {
                final viewSize = constraints.biggest;
                Offset lastOffset = Offset.zero;
                return GestureDetector(
                  onLongPressStart: (_) {
                    lastOffset = Offset.zero;
                    setState(() {
                      _spinning = false;
                      _setHighlight(true);
                    });
                  },
                  onLongPressEnd: (_) {
                    setState(() {
                      _spinning = true;
                      _applySpin();
                      _setHighlight(false);
                    });
                  },
                  onLongPressMoveUpdate: (details) {
                    final delta = details.offsetFromOrigin - lastOffset;
                    lastOffset = details.offsetFromOrigin;
                    final dYaw = -delta.dx / viewSize.width * 3.14;
                    final dPitch = delta.dy / viewSize.height * 3.14;
                    _manual =
                        _manual *
                        vm.Quaternion.axisAngle(vm.Vector3(0, 1, 0), dYaw) *
                        vm.Quaternion.axisAngle(vm.Vector3(1, 0, 0), dPitch);
                    final spin = _spin;
                    if (spin != null) spin.manual = _manual * spin.manual;
                    _manual = vm.Quaternion.identity();
                  },
                  child: SceneView(
                    _scene,
                    cameraBuilder: (elapsed) => _camera ?? _fallbackCamera(),
                  ),
                );
              },
            )
          else
            const Center(child: CircularProgressIndicator()),
          if (widget.hintText != null)
            Positioned(
              top: 16,
              left: 16,
              child: _HintPill(text: widget.hintText!, foreground: foreground),
            ),
          Positioned(
            top: 12,
            right: 12,
            child: Row(
              children: [
                _ControlButton(
                  icon: _spinning ? Icons.pause : Icons.play_arrow,
                  label: _spinning ? widget.pauseLabel : widget.playLabel,
                  onTap: _toggleSpin,
                  foreground: foreground,
                ),
                const SizedBox(width: 8),
                _ControlButton(
                  icon: Icons.refresh,
                  label: widget.resetLabel,
                  onTap: _resetView,
                  foreground: foreground,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Cámara de servicio mientras los límites del modelo no están disponibles.
  ///
  /// Solo se ve un frame o dos; [cameraFramingNode] sustituye a esta en cuanto
  /// la geometría se realiza.
  PerspectiveCamera _fallbackCamera() {
    return PerspectiveCamera(
      position: vm.Vector3(0, 1.2, 5.0),
      target: vm.Vector3(0, 0, 0),
    );
  }
}

class _ViewerMessage extends StatelessWidget {
  const _ViewerMessage({required this.text, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.broken_image_outlined, color: color, size: 40),
          const SizedBox(height: 12),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _HintPill extends StatelessWidget {
  const _HintPill({required this.text, this.foreground});

  final String text;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.threed_rotation,
            color: foreground ?? Colors.white,
            size: 16,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(color: foreground ?? Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.onTap,
    this.label,
    this.foreground,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? label;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: Semantics(
        button: true,
        label: label,
        child: Tooltip(
          message: label ?? '',
          excludeFromSemantics: label == null,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                icon,
                color: foreground ?? const Color(0xFF1A1A2E),
                size: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Componente de rotación automática con giro manual por gesto largo.
class _ModelSpin extends Component {
  _ModelSpin({required this.degreesPerSecond, this.spinning = true});

  double degreesPerSecond;
  bool spinning;
  vm.Quaternion manual = vm.Quaternion.identity();
  double _spinYaw = 0;

  @override
  void update(double deltaSeconds) {
    if (spinning) {
      _spinYaw += degreesPerSecond * deltaSeconds;
    }
    node.rotation =
        manual * vm.Quaternion.axisAngle(vm.Vector3(0, 1, 0), _spinYaw);
    node.markTransformDirty();
  }

  void reset() {
    _spinYaw = 0;
    manual = vm.Quaternion.identity();
  }
}
