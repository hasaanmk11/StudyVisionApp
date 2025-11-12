import 'package:app/features/study_materials/data/model/meterial_model.dart';
import 'package:app/features/study_materials/domain/repos/send_meterial_repos.dart';

class GetMaterials {
  final SendMeterialRepos repository;

  GetMaterials(this.repository);

  Future<List<MaterialModel>> call() async {
    return await repository.getMaterials();
  }
}
