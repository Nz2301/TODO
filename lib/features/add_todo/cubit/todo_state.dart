part of 'todo_cubit.dart';

class AddToDoState {
  const AddToDoState({this.status = Status.initial});

  final Status status;

  AddToDoState copyWith({Status? status}) {
    return AddToDoState(status: status ?? this.status);
  }
}
