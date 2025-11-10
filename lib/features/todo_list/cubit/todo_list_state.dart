part of 'todo_list_cubit.dart';

class TodoListState extends Equatable {
  const TodoListState({
    this.status = Status.initial,
    this.filterdList = const [],
    this.list = const [],
    this.number = 1,
  });

  final Status status;
  final List<ToDo> list;
  final List<ToDo> filterdList;
  final int number;

  TodoListState copyWith({
    Status? status,
    List<ToDo>? list,
    List<ToDo>? filterdList,
    int? number,
  }) {
    return TodoListState(
      status: status ?? this.status,
      list: list ?? this.list,
      filterdList: filterdList ?? this.filterdList,
      number: number ?? this.number,
    );
  }

  @override
  List<Object> get props => [status, list, filterdList, number];
}
