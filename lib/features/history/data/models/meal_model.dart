import 'package:hive/hive.dart';

class MealModel {
  MealModel({
    required this.id,
    required this.imagePath,
    required this.foodName,
    required this.ingredients,
    required this.estimatedWeight,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.vitamins,
    required this.minerals,
    required this.createdAt,
  });

  final int id;
  final String imagePath;
  final String foodName;
  final List<String> ingredients;
  final double estimatedWeight;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final double sugar;
  final Map<String, double> vitamins;
  final Map<String, double> minerals;
  final DateTime createdAt;

  MealModel copyWith({
    int? id,
    String? imagePath,
    String? foodName,
    List<String>? ingredients,
    double? estimatedWeight,
    double? calories,
    double? protein,
    double? carbs,
    double? fat,
    double? fiber,
    double? sugar,
    Map<String, double>? vitamins,
    Map<String, double>? minerals,
    DateTime? createdAt,
  }) {
    return MealModel(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      foodName: foodName ?? this.foodName,
      ingredients: ingredients ?? this.ingredients,
      estimatedWeight: estimatedWeight ?? this.estimatedWeight,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      fiber: fiber ?? this.fiber,
      sugar: sugar ?? this.sugar,
      vitamins: vitamins ?? this.vitamins,
      minerals: minerals ?? this.minerals,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MealModelAdapter extends TypeAdapter<MealModel> {
  @override
  final int typeId = 0;

  @override
  MealModel read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < fieldCount; i++) {
      fields[reader.readByte()] = reader.read();
    }

    return MealModel(
      id: fields[0] as int,
      imagePath: fields[1] as String,
      foodName: fields[2] as String,
      ingredients: List<String>.from(fields[3] as List),
      estimatedWeight: fields[4] as double,
      calories: fields[5] as double,
      protein: fields[6] as double,
      carbs: fields[7] as double,
      fat: fields[8] as double,
      fiber: fields[9] as double,
      sugar: fields[10] as double,
      vitamins: Map<String, double>.from(fields[11] as Map),
      minerals: Map<String, double>.from(fields[12] as Map),
      createdAt: fields[13] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, MealModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.imagePath)
      ..writeByte(2)
      ..write(obj.foodName)
      ..writeByte(3)
      ..write(obj.ingredients)
      ..writeByte(4)
      ..write(obj.estimatedWeight)
      ..writeByte(5)
      ..write(obj.calories)
      ..writeByte(6)
      ..write(obj.protein)
      ..writeByte(7)
      ..write(obj.carbs)
      ..writeByte(8)
      ..write(obj.fat)
      ..writeByte(9)
      ..write(obj.fiber)
      ..writeByte(10)
      ..write(obj.sugar)
      ..writeByte(11)
      ..write(obj.vitamins)
      ..writeByte(12)
      ..write(obj.minerals)
      ..writeByte(13)
      ..write(obj.createdAt);
  }
}
