import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/util/app_shapes.dart';

/// How long a card glows.
const Duration _glow = Duration(milliseconds: 1200);

/// Which card glows, and how often one was asked to, so the same card can
/// glow again.
typedef AssetFlash = ({String id, int count});

/// Asks the card of an asset to glow briefly, e.g. one a dropped file
/// turned out to be already, so the eye finds it in the grid.
class AssetFlashController extends ValueNotifier<AssetFlash?> {
  AssetFlashController() : super(null);

  /// Lets the card of [id] glow; a card built later, e.g. once the grid
  /// scrolled to it, glows too until the glow is over.
  void flash(String id) {
    value = (id: id, count: ++_requests);
    _timer?.cancel();
    _timer = Timer(_glow, () => value = null);
  }

  /// Counts every request, also across glows that are over.
  int _requests = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Lets [child] glow in the primary color whenever [flash] names [id].
class AssetCardFlash extends StatefulWidget {
  const AssetCardFlash({
    required this.flash,
    required this.id,
    required this.child,
    super.key,
  });

  final ValueListenable<AssetFlash?> flash;
  final String id;
  final Widget child;

  @override
  State<AssetCardFlash> createState() => _AssetCardFlashState();
}

class _AssetCardFlashState extends State<AssetCardFlash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowing = AnimationController(
    vsync: this,
    duration: _glow,
  );

  /// The request glowed for last, so a rebuild doesn't glow again.
  int? _shown;

  @override
  void initState() {
    super.initState();
    widget.flash.addListener(_onFlash);
    _onFlash();
  }

  @override
  void didUpdateWidget(AssetCardFlash oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.flash != widget.flash) {
      oldWidget.flash.removeListener(_onFlash);
      widget.flash.addListener(_onFlash);
    }
    // A reused state may stand for another asset now.
    if (oldWidget.id != widget.id) {
      _glowing.value = 0;
      _shown = null;
      _onFlash();
    }
  }

  @override
  void dispose() {
    widget.flash.removeListener(_onFlash);
    _glowing.dispose();
    super.dispose();
  }

  void _onFlash() {
    final flash = widget.flash.value;
    if (flash == null || flash.id != widget.id || flash.count == _shown) {
      return;
    }
    _shown = flash.count;
    _glowing.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return AnimatedBuilder(
      animation: _glowing,
      child: widget.child,
      builder: (context, child) {
        // Two pulses that fade out.
        final t = _glowing.value;
        final strength = t == 0
            ? 0.0
            : math.sin(t * math.pi * 2).abs() * (1 - t);
        if (strength == 0) return child!;
        return DecoratedBox(
          key: const Key('asset_card_flash'),
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.16 * strength),
            border: Border.all(
              color: primary.withValues(alpha: strength),
              width: 3,
            ),
            borderRadius: BorderRadius.circular(AppShapes.medium),
          ),
          child: child,
        );
      },
    );
  }
}
