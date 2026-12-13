import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stelaris/util/l10n_ext.dart';
import 'package:stelaris/util/stelaris_icons.dart';

class SettingsEndTile extends StatelessWidget {
  const SettingsEndTile({this.clock = const Clock(), super.key});

  /// Where the year comes from.
  final Clock clock;

  /// The heart is an icon rather than the ❤ glyph: the app font lacks it,
  /// so the web build would fetch an emoji font just for this line.
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium;
    // Split around the heart, so it works wherever a language puts it. A
    // translation without the heart shows the text alone.
    const marker = '\u0000';
    final footer = context.l10n.settings_end_tile_footer(
      '${clock.now().year}',
      marker,
    );
    final heartAt = footer.indexOf(marker);
    return Center(
      child: Text.rich(
        TextSpan(
          children: [
            if (heartAt < 0)
              TextSpan(text: footer)
            else ...[
              TextSpan(text: footer.substring(0, heartAt)),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Icon(
                  StelarisIcons.heart,
                  key: const Key('settings_end_tile_heart'),
                  size: style?.fontSize,
                  color: Colors.red,
                ),
              ),
              // A second heart in a translation is dropped.
              TextSpan(
                text: footer.substring(heartAt + 1).replaceAll(marker, ''),
              ),
            ],
          ],
        ),
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }
}
