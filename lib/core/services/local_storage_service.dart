import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/history/data/models/meal_model.dart';

class LocalStorageService {
  Box<MealModel>? _mealBox;

  Future<void> init() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(appDocDir.path);

    if (!Hive.isAdapterRegistered(MealModelAdapter().typeId)) {
      Hive.registerAdapter(MealModelAdapter());
    }

    _mealBox = await Hive.openBox<MealModel>('meals');
  }

  Box<MealModel> get mealBox {
    if (_mealBox == null || !_mealBox!.isOpen) {
      throw StateError('Hive meal box is not open');
    }
    return _mealBox!;
  }
}
