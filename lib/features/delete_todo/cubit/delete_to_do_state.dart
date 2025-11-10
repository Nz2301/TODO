part of 'delete_to_do_cubit.dart';

class DeleteToDoState extends Equatable {
  const DeleteToDoState({this.status = Status.initial, this.todo});

  final Status status;
  final ToDo? todo;

  DeleteToDoState copyWith({Status? status, ToDo? todo}) {
    return DeleteToDoState(
      status: status ?? this.status,
      todo: todo ?? this.todo,
    );
  }

  @override
  List<Object?> get props => [status, todo];
}
