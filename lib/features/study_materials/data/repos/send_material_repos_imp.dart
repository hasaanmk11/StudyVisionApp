import 'dart:io';
import 'package:app/features/study_materials/data/datasource/send_material_datasource.dart';
import 'package:app/features/study_materials/data/model/meterial_model.dart';

import 'package:app/features/study_materials/domain/repos/send_meterial_repos.dart';

class SendMaterialReposImp implements SendMeterialRepos {
  final SendMaterialDatasource datasource;
  SendMaterialReposImp(this.datasource);

  @override
  Future<void> sendMaterial(MaterialModel model, File? imageFile) async {
    await datasource.sendMaterialsToFirebase(model, imageFile);
  }
  Future<List<MaterialModel>> getMaterials() async {
    return await datasource.getMaterialsFromFirebase();
  }
}
