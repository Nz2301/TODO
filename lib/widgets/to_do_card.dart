import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/features/delete_todo/delete_todo.dart';
import 'package:todolist/features/edit_todo/cubit/edit_todo_cubit.dart';
import 'package:todolist/features/edit_todo/views/edit_todo.dart';
import 'package:todolist/features/todo_list/cubit/todo_list_cubit.dart';
import 'package:todolist/models/models.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';
import 'package:todolist/widgets/bottom_sheet.dart';
import 'package:todolist/widgets/widgets.dart';

class ToDoCard extends StatefulWidget {
  const ToDoCard({super.key, required this.todo});
  final ToDo todo;

  @override
  State<ToDoCard> createState() => _ToDoCardState();
}

class _ToDoCardState extends State<ToDoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: horizontalPadding16 + verticalPadding4,
      padding: allPadding12,
      decoration: BoxDecoration(
        borderRadius: allRadius12,
        color: Color(0xffe5e3ff),
      ),
      child: Row(
        children: [
          Container(
            height: 25,
            width: 5,
            decoration: BoxDecoration(
              color: widget.todo.isDone ? Colors.deepPurple : Colors.green,
              borderRadius: allRadius4,
            ),
          ),
          // horizontalMargin4,
          BlocProvider(
            create: (context) => EditTodoCubit(repo: context.read<Repo>()),
            child: BlocBuilder<EditTodoCubit, EditTodoState>(
              builder: (context, state) {
                if (state.status == Status.loaded) {
                  context.read<TodoListCubit>().getList();
                  context.read<TodoListCubit>().filterdList();
                }
                return Checkbox(
                  value: widget.todo.isDone,
                  onChanged: (bool? newValue) {
                    if (newValue == null) return;

                    final updatedTodo = widget.todo.copyWith(isDone: newValue);
                    context.read<EditTodoCubit>().update(updatedTodo);
                  },
                );
              },
            ),
          ),
          Expanded(child: Text(widget.todo.title)),
          GestureDetector(
            onTap: () {
              showToDoSheet(
                context,
                BlocProvider.value(
                  value: context.read<TodoListCubit>(),
                  child: EditTodo(todo: widget.todo),
                ),
              );
            },
            child: Container(
              padding: allPadding8,
              decoration: BoxDecoration(
                borderRadius: allRadius10,
                color: Color(0xff000001),
              ),
              child: Icon(Icons.edit, color: Colors.white, size: 20),
            ),
          ),
          horizontalMargin4,
          GestureDetector(
            onTap: () {
              showToDoSheet(
                context,
                BlocProvider.value(
                  value: context.read<TodoListCubit>(),
                  child: ToDoDelete(todo: widget.todo),
                ),
              );
            },
            child: Container(
              padding: allPadding8,
              decoration: BoxDecoration(
                borderRadius: allRadius10,
                color: Color(0xff000001),
              ),
              child: Icon(Icons.delete, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
