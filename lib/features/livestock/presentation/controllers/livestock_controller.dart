import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/livestock.dart';
import '../../domain/usecases/get_livestock_usecase.dart';
import '../../domain/usecases/add_livestock_usecase.dart';

class LivestockController extends StateNotifier<AsyncValue<List<Livestock>>> {
  final GetLivestockUseCase _getLivestock;
  final AddLivestockUseCase _addLivestock;

  LivestockController(this._getLivestock, this._addLivestock) : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    _getLivestock().listen(
      (livestock) {
        state = AsyncValue.data(livestock);
      },
      onError: (error, stackTrace) {
        state = AsyncValue.error(error, stackTrace);
      },
    );
  }

  Future<void> addLivestock(Livestock livestock) async {
    try {
      await _addLivestock(livestock);
    } catch (e) {
      // Error handling can be improved
      print('Error adding livestock: $e');
    }
  }
}
