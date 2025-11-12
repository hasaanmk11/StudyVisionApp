import 'dart:io';

import 'package:app/features/study_materials/data/model/meterial_model.dart';
import 'package:app/features/study_materials/domain/repos/send_meterial_repos.dart';

class SendMaterials {
  final SendMeterialRepos repos;
  SendMaterials(this.repos);

  Future<void> call(MaterialModel model, File? imageFile) async {
    await repos.sendMaterial(model, imageFile);
  }
}
