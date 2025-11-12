import 'dart:io';

import 'package:app/features/study_materials/data/model/meterial_model.dart';


abstract class SendMeterialRepos {
  Future<void> sendMaterial(MaterialModel model, File? imageFile);
    Future<List<MaterialModel>> getMaterials();
}
