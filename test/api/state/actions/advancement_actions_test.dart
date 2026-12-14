import 'package:stelaris_models/stelaris_models.dart';
import 'package:stelaris/api/state/model_kinds.dart';

import '../../../support/list_actions.dart';

void main() {
  listActionTests<AdvancementModel>(
    kind: advancementKind,
    model: (id, {projectId}) =>
        AdvancementModel(uiName: id, id: id, projectId: projectId),
  );
}
