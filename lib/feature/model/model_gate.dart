import 'package:async_redux/async_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/state/actions/model_actions.dart';
import 'package:stelaris/api/state/app_state.dart';
import 'package:stelaris/api/util/navigation.dart';
import 'package:stelaris/feature/base/gate_progress.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/l10n/app_localizations.dart';
import 'package:stelaris/util/dispatch_ext.dart';
import 'package:stelaris/util/l10n_ext.dart';

/// Opens the model a detail location names before showing its detail page.
///
/// When the model with [id] is selected already, as after a tap on its card,
/// [child] shows right away. Otherwise it is loaded and selected (see
/// [OpenModelAction]) while a spinner shows; when that fails the person is
/// sent to [listLocation] with a notice, since the link points to a model
/// that is gone or out of reach.
class ModelGate extends StatefulWidget {
  const ModelGate({
    required this.kind,
    required this.id,
    required this.listLocation,
    required this.child,
    super.key,
  });

  final ModelKind kind;
  final String id;
  final String listLocation;
  final Widget child;

  @override
  State<ModelGate> createState() => _ModelGateState();
}

class _ModelGateState extends State<ModelGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _open());
  }

  @override
  void didUpdateWidget(ModelGate oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _open());
    }
  }

  String _label(AppLocalizations l10n) => switch (widget.kind.entry) {
    NavigationEntry.attributes => l10n.gate_opening_attribute,
    NavigationEntry.items => l10n.gate_opening_item,
    NavigationEntry.advancements => l10n.gate_opening_advancement,
    NavigationEntry.font => l10n.gate_opening_font,
    NavigationEntry.sound => l10n.gate_opening_sound,
    NavigationEntry.blockstates => l10n.gate_opening_blockstate,
    NavigationEntry.expression => l10n.gate_opening_expression,
    NavigationEntry.function => l10n.gate_opening_function,
  };

  bool _isOpen(AppState state) =>
      widget.kind.selectedOf(state)?.id == widget.id;

  Future<void> _open() async {
    if (!mounted) return;
    if (_isOpen(StoreProvider.state<AppState>(context, notify: false))) return;
    final String id = widget.id;
    final outcome = await context.dispatchAndCatch(widget.kind.open(id));
    // Only a load that failed means the model is out of reach. One that was
    // dropped, because the same model is loading already, is not; nor is a
    // failure for an id this gate no longer shows.
    if (!mounted || outcome.error == null || widget.id != id) return;
    context.showWarningSnackBar(context.l10n.snackbar_model_not_found);
    context.go(widget.listLocation);
  }

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, bool>(
      converter: (store) => _isOpen(store.state),
      builder: (context, isOpen) =>
          isOpen ? widget.child : GateProgress(label: _label(context.l10n)),
    );
  }
}
