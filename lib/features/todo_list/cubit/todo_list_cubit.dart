import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';

part 'todo_list_state.dart';

class TodoListCubit extends Cubit<TodoListState> {
  TodoListCubit({required this.repo}) : super(TodoListState());

  final Repo repo;

  Future<void> getList() async {
    try {
      emit(state.copyWith(status: Status.loading));

      final list = await repo.getListOfToDo();

      emit(state.copyWith(status: Status.loaded, list: list));
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }

  void filterdList({int? number}) {
    int val = number ?? state.number;

    final list = val == 1
        ? state.list
        : state.list
              .where(
                (todo) => val == 2 ? todo.isDone == true : todo.isDone == false,
              )
              .toList();
    emit(state.copyWith(filterdList: list, number: number));
  }
}
