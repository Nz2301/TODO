import 'package:hive/hive.dart';
import 'package:todolist/models/to_do.dart';

class Repo {
  final box = Hive.box<ToDo>('todo');

  Future<List<ToDo>> getListOfToDo() async {
    List<ToDo> listOfToDo = box.values.toList();
    return listOfToDo;
  }

  Future<void> getToDo(String id) async {
    box.get(id);
  }

  Future<void> saveToDo(ToDo todo) async {
    await box.put(todo.id, todo);
  }

  Future<void> removeToDo(String id) async {
    await box.delete(id);
  }
}
