import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:stelaris/api/api_service.dart';
import 'package:stelaris/feature/asset/preview/texture_preview.dart';
import 'package:stelaris/util/png_size.dart';
import 'package:stelaris_models/stelaris_models.dart';

/// The icon of a project's resource pack, sized by its PNG header.
class ProjectPackIcon {
  ProjectPackIcon(Uint8List bytes)
    : bytes = Future.value(bytes),
      size = pngSize(bytes);

  /// The image, already there. A future since the thumbnail takes one.
  final Future<Uint8List> bytes;

  /// The width and height the header declares, null when it is no PNG.
  final ({int width, int height})? size;
}

/// Loads the pack icon of [project], null when it has none.
typedef ProjectPackIconLoader = Future<ProjectPackIcon?> Function(
  Project project,
);

/// Loads the icon of the resource pack of [project] from the backend.
///
/// The project names the icon asset, so only its content is requested, and
/// nothing at all for a project without one. A failed request answers null
/// as well: the overview then shows the project without a picture.
Future<ProjectPackIcon?> loadProjectPackIcon(Project project) async {
  final projectId = project.id;
  final iconAssetId = project.packIconAssetId;
  if (projectId == null || iconAssetId == null) return null;
  try {
    final bytes = await ApiService().assetApi.content(projectId, iconAssetId);
    return ProjectPackIcon(Uint8List.fromList(bytes));
  } on Object {
    return null;
  }
}

/// What stands in front of a project in the overview: its pack icon as a
/// thumbnail, or a folder while [icon] loads and when the project has none.
class ProjectLeading extends StatelessWidget {
  const ProjectLeading({
    required this.icon,
    required this.isSelected,
    super.key,
  });

  final Future<ProjectPackIcon?>? icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: TextureThumbnail.size,
      child: FutureBuilder<ProjectPackIcon?>(
        future: icon,
        builder: (context, snapshot) {
          final icon = snapshot.data;
          if (icon == null) {
            return Icon(
              isSelected ? Icons.folder : Icons.folder_outlined,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
              size: 22,
            );
          }
          // The icon stands for the project here, nobody judges its
          // transparency.
          return TextureThumbnail.sized(
            bytes: icon.bytes,
            width: icon.size?.width,
            height: icon.size?.height,
            checkerboard: false,
          );
        },
      ),
    );
  }
}
