part of 'edit_todo_cubit.dart';

class EditTodoState extends Equatable {
  const EditTodoState({this.status = Status.initial, this.todo});

  final Status status;
  final ToDo? todo;

  EditTodoState copyWith({Status? status, ToDo? todo}) {
    return EditTodoState(
      status: status ?? this.status,
      todo: todo ?? this.todo,
    );
  }

  @override
  List<Object> get props => [status];
}
