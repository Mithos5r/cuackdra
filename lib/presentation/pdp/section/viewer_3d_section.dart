import 'package:flutter/material.dart';
import 'package:flutter_scene/scene.dart' hide Material;
import 'package:vector_math/vector_math.dart' as vm;

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

class Viewer3dSection extends StatefulWidget {
  const Viewer3dSection({super.key});

  @override
  State<Viewer3dSection> createState() => _Viewer3dSectionState();
}

class _Viewer3dSectionState extends State<Viewer3dSection> {
  final Scene _scene = Scene();
  final double _degreesPerSecond = 8;
  bool _spinning = true;
  vm.Quaternion _manual = vm.Quaternion.identity();
  bool _ready = false;
  bool _failed = false;

  static const double _orbitRadius = 5.0;
  static const double _orbitHeight = 1.2;

  PerspectiveCamera _camera() {
    return PerspectiveCamera(
      position: vm.Vector3(0, _orbitHeight, _orbitRadius),
      target: vm.Vector3(0, 0, 0),
    );
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final model = await loadScene('assets/models/flutter_duck.glb');
      final spin = DuckSpin(degreesPerSecond: _degreesPerSecond);
      _spinRef = spin;
      model.addComponent(spin);
      _scene.add(model);
      _duckNodes = model.meshNodes.toList(growable: false);
      _scene.highlightStyle.thickness = 3.5;
      if (mounted) setState(() => _ready = true);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  List<Node> _duckNodes = <Node>[];

  void _setHighlight(bool enabled) {
    if (_duckNodes.isEmpty) return;
    final color = enabled ? vm.Vector4(1.0, 0.35, 0.0, 1.0) : null;
    for (final node in _duckNodes) {
      node.highlightColor = color;
    }
  }

  DuckSpin? _spinRef;

  void _updateSpin() {
    final spin = _spinRef;
    if (spin == null) return;
    spin.degreesPerSecond = _degreesPerSecond;
    spin.spinning = _spinning;
    spin.manual = _manual * spin.manual;
    _manual = vm.Quaternion.identity();
  }

  void _toggleSpin() {
    setState(() {
      _spinning = !_spinning;
      _updateSpin();
    });
  }

  void _resetView() {
    setState(() {
      final spin = _spinRef;
      if (spin != null) spin.reset();
      _manual = vm.Quaternion.identity();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 340,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.skyLight, AppColors.skyBlue],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (_failed)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.broken_image_outlined,
                    color: AppColors.textMuted,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppLocalizations.of(context).viewerUnavailable,
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ),
            )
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
                      _updateSpin();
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
                    final spin = _spinRef;
                    if (spin != null) {
                      spin.manual = _manual * spin.manual;
                    }
                    _manual = vm.Quaternion.identity();
                  },
                  child: SceneView(
                    _scene,
                    cameraBuilder: (elapsed) => _camera(),
                  ),
                );
              },
            )
          else
            const Center(child: CircularProgressIndicator()),
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.threed_rotation,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    AppLocalizations.of(context).viewerHint,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Row(
              children: [
                _ControlButton(
                  icon: _spinning ? Icons.pause : Icons.play_arrow,
                  onTap: _toggleSpin,
                ),
                const SizedBox(width: 8),
                _ControlButton(icon: Icons.refresh, onTap: _resetView),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: AppColors.textPrimary, size: 20),
        ),
      ),
    );
  }
}

/// Componente de rotación del pato.
class DuckSpin extends Component {
  double degreesPerSecond;
  bool spinning;
  vm.Quaternion manual;
  double _spinYaw = 0;

  DuckSpin({
    required this.degreesPerSecond,
    this.spinning = true,
    vm.Quaternion? manual,
  }) : manual = manual ?? vm.Quaternion.identity();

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
