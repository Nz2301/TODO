import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/models/models.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';

part 'todo_state.dart';

class AddToDoCubit extends Cubit<AddToDoState> {
  AddToDoCubit({required this.repo}) : super(AddToDoState());

  final Repo repo;

  Future<void> addToDo(ToDo todo) async {
    try {
      emit(state.copyWith(status: Status.loading));
      await repo.saveToDo(todo);
      emit(state.copyWith(status: Status.loaded));
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
