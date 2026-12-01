import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/asset/picker/picked_asset_file.dart';

/// How long the info line says that files were skipped.
const Duration _skippedShown = Duration(seconds: 6);

/// Sorts dropped or chosen files by their [extension] for an
/// [AssetDropInfoLine]: [take] keeps the fitting ones, and the line says for
/// a while how many others were skipped, shaking when none was left.
class AssetDropInfoController extends ChangeNotifier {
  AssetDropInfoController({required this.extension});

  /// The file extension taken, e.g. `.ogg`, in lower case.
  final String extension;

  int _skipped = 0;

  /// How many files of the last drop or choice were skipped, 0 once the
  /// line no longer says so.
  int get skipped => _skipped;

  Timer? _timer;

  /// Counts the drops that left nothing, so the line shakes once for each.
  final ValueNotifier<int> _shakes = ValueNotifier(0);

  /// The files of [files] with the [extension]; the others are counted as
  /// skipped.
  List<PendingAssetFile> take(List<PendingAssetFile> files) {
    final taken = [
      for (final file in files)
        if (file.name.toLowerCase().endsWith(extension)) file,
    ];
    final skipped = files.length - taken.length;
    if (skipped > 0) {
      _timer?.cancel();
      _timer = Timer(_skippedShown, () {
        _skipped = 0;
        notifyListeners();
      });
      _skipped = skipped;
      notifyListeners();
      if (taken.isEmpty) _shakes.value++;
    }
    return taken;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _shakes.dispose();
    super.dispose();
  }
}

/// The line above the grid of an asset picker: says that files can be
/// dropped, with a link to the file dialog for those who do not drag, or
/// for a while how many files the [controller] skipped.
class AssetDropInfoLine extends StatefulWidget {
  const AssetDropInfoLine({
    required this.controller,
    required this.hint,
    required this.skippedMessage,
    required this.chooseLabel,
    required this.onChoose,
    this.chooseKey,
    super.key,
  });

  final AssetDropInfoController controller;

  /// What a drop does, followed by the [chooseLabel] link.
  final String hint;

  /// Says how many files were skipped and why.
  final String Function(int count) skippedMessage;
  final String chooseLabel;
  final VoidCallback onChoose;
  final Key? chooseKey;

  @override
  State<AssetDropInfoLine> createState() => _AssetDropInfoLineState();
}

class _AssetDropInfoLineState extends State<AssetDropInfoLine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  @override
  void initState() {
    super.initState();
    widget.controller._shakes.addListener(_onShake);
  }

  @override
  void didUpdateWidget(AssetDropInfoLine oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller._shakes.removeListener(_onShake);
      widget.controller._shakes.addListener(_onShake);
    }
  }

  @override
  void dispose() {
    widget.controller._shakes.removeListener(_onShake);
    _shake.dispose();
    super.dispose();
  }

  void _onShake() => _shake.forward(from: 0);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) => AnimatedBuilder(
      animation: _shake,
      child: _buildLine(context),
      // A few swings that die down, like a refused password.
      builder: (context, child) => Transform.translate(
        offset: Offset(
          math.sin(_shake.value * math.pi * 6) * 6 * (1 - _shake.value),
          0,
        ),
        child: child,
      ),
    ),
  );

  Widget _buildLine(BuildContext context) {
    final theme = Theme.of(context);
    final count = widget.controller.skipped;
    final skipped = count > 0;
    final color = skipped
        ? theme.colorScheme.error
        : theme.colorScheme.onSurfaceVariant;
    return Row(
      children: [
        Icon(
          skipped ? Icons.error_outline : Icons.info_outline,
          size: 16,
          color: color,
        ),
        const SizedBox(width: 8),
        Flexible(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            layoutBuilder: (current, previous) => Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [...previous, ?current],
            ),
            child: Text(
              skipped ? widget.skippedMessage(count) : widget.hint,
              key: ValueKey(skipped),
              style: theme.textTheme.bodySmall?.copyWith(color: color),
            ),
          ),
        ),
        const SizedBox(width: 4),
        TextButton(
          key: widget.chooseKey,
          style: TextButton.styleFrom(
            visualDensity: VisualDensity.compact,
            textStyle: theme.textTheme.bodySmall,
          ),
          onPressed: widget.onChoose,
          child: Text(widget.chooseLabel),
        ),
      ],
    );
  }
}
