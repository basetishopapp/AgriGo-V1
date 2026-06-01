import '../entities/crop.dart';
import '../repositories/crop_repository.dart';

class GetCropsUseCase {
  final CropRepository repository;

  GetCropsUseCase(this.repository);

  Stream<List<Crop>> call() {
    return repository.getCrops();
  }
}
