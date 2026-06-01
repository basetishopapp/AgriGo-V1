import '../entities/livestock.dart';
import '../repositories/livestock_repository.dart';

class GetLivestockUseCase {
  final LivestockRepository repository;

  GetLivestockUseCase(this.repository);

  Stream<List<Livestock>> call() {
    return repository.getLivestock();
  }
}
