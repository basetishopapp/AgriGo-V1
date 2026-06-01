import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/crop.dart';
import '../../domain/usecases/get_crops_usecase.dart';

class CropController extends StateNotifier<AsyncValue<List<Crop>>> {
  final GetCropsUseCase _getCrops;

  CropController(this._getCrops) : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    _getCrops().listen(
      (crops) {
        state = AsyncValue.data(crops);
      },
      onError: (error, stackTrace) {
        state = AsyncValue.error(error, stackTrace);
      },
    );
  }

  Future<void> addCrop(Crop crop) async {
    // In a full implementation, I'd use an AddCropUseCase
    // For now, I'm just showing the structure
  }
}
