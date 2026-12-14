import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// What a gate shows while it opens what a location names: a spinner with
/// [label], saying what is on its way, e.g. "Opening item…".
///
/// It appears only after [delay], so an opening that is done at once - the
/// usual case - shows nothing at all instead of a flash.
class GateProgress extends StatefulWidget {
  const GateProgress({
    required this.label,
    this.delay = const Duration(milliseconds: 300),
    super.key,
  });

  final String label;
  final Duration delay;

  @override
  State<GateProgress> createState() => _GateProgressState();
}

class _GateProgressState extends State<GateProgress> {
  Timer? _timer;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) {
      return const SizedBox.expand();
    }
    return Center(
      child: Semantics(
        liveRegion: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              widget.label,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
