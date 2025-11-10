import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';

part 'delete_to_do_state.dart';

class DeleteToDoCubit extends Cubit<DeleteToDoState> {
  DeleteToDoCubit({required this.repo}) : super(DeleteToDoState());

  final Repo repo;

  Future<void> deleteToDo(ToDo todo) async {
    try {
      emit(state.copyWith(status: Status.loading));

      await repo.removeToDo(todo.id);

      emit(state.copyWith(status: Status.loaded, todo: todo));
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
