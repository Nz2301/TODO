import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';

part 'edit_todo_state.dart';

class EditTodoCubit extends Cubit<EditTodoState> {
  EditTodoCubit({required this.repo}) : super(EditTodoState());

  final Repo repo;

  Future<void> update(ToDo todo) async {
    try {
      emit(state.copyWith(status: Status.loading));

      await repo.saveToDo(todo);
      emit(state.copyWith(status: Status.loaded));
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
