import '../entities/livestock.dart';
import '../repositories/livestock_repository.dart';

class AddLivestockUseCase {
  final LivestockRepository repository;

  AddLivestockUseCase(this.repository);

  Future<void> call(Livestock livestock) {
    return repository.addLivestock(livestock);
  }
}
