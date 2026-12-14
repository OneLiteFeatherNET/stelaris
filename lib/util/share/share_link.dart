import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/feature/base/snackbar/info_bar.dart';
import 'package:stelaris/feature/model/detail_tabs.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/share/base_href.dart';

/// The absolute link to the app route [location], e.g.
/// `/projects/42/items/i1?tab=lore`, for an app served from [baseHref].
///
/// Built from the deployment's base, not from the page open now: so a
/// deployment below a sub path (`https://host/ui/`) keeps its prefix, and
/// nothing of the current address - its query, or credentials in it - leaks
/// into the link.
Uri shareLink(Uri baseHref, String location) =>
    resolveInApp(baseHref, location).replace(userInfo: '');

/// Copies the link to the page open now, on [tab] when given, and says so.
Future<void> copyPageLink(BuildContext context, {DetailTab? tab}) async {
  final Uri location = Uri(
    path: GoRouter.of(context).state.uri.path,
    queryParameters: tab == null ? null : {detailTabParameter: tab.id},
  );
  await Clipboard.setData(
    ClipboardData(
      text: shareLink(appBaseHref(), location.toString()).toString(),
    ),
  );
  if (!context.mounted) return;
  context.showSuccessSnackBar(context.l10n.snackbar_link_copied);
}
