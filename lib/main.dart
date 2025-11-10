import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/app/app.dart';
import 'package:todolist/models/models.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ToDoAdapter());
  await Hive.openBox<ToDo>('todo');

  final prefs = await SharedPreferences.getInstance();
  final savedLocale = prefs.getString('locale');

  runApp(App(initialLocale: savedLocale != null ? Locale(savedLocale) : null));
}
