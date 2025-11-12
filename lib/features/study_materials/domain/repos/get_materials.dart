import 'package:app/features/study_materials/data/model/meterial_model.dart';

abstract class GetMaterialsRepo {
    Future<List<MaterialModel>> getMaterials();
}
