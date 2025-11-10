import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'to_do.freezed.dart';
part 'to_do.g.dart';

@freezed
class ToDo with _$ToDo {
  @HiveType(typeId: 0, adapterName: 'ToDoAdapter')
  const factory ToDo({
    @HiveField(0) required String id,
    @HiveField(1) required String title,
    @HiveField(2) @Default(false) bool isDone,
    @HiveField(3) required DateTime createdAt,
  }) = _ToDo;
}
