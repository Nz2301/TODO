import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/features/add_todo/cubit/todo_cubit.dart';
import 'package:todolist/features/todo_list/cubit/todo_list_cubit.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';
import 'package:todolist/widgets/text_input.dart';
import 'package:todolist/widgets/widgets.dart';
import 'package:uuid/uuid.dart';

class AddToDo extends StatefulWidget {
  const AddToDo({super.key});

  @override
  State<AddToDo> createState() => _AddToDoState();
}

class _AddToDoState extends State<AddToDo> {
  final TextEditingController _titleController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final loc = AppLocalizations.of(context)!;

    return BlocProvider<AddToDoCubit>(
      create: (context) => AddToDoCubit(repo: context.read<Repo>()),
      child: BlocBuilder<AddToDoCubit, AddToDoState>(
        builder: (context, state) {
          if (state.status == Status.loaded) {
            context.read<TodoListCubit>().getList();
            context.read<TodoListCubit>().filterdList();
            Navigator.pop(context);
          }
          return SingleChildScrollView(
            padding: allPadding16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 5,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFE4E8EC),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                verticalMargin16,
                Text(
                  loc.please_enter_task,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF384048),
                    fontSize: 20,
                    fontFamily: 'SF Pro Display',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                verticalMargin16,
                Row(
                  children: [
                    Text(
                      loc.please_enter_task,
                      style: TextStyle(
                        color: Color(0xFF8090A0),
                        fontSize: 12,
                        fontFamily: 'SF Pro',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                verticalMargin8,
                TextInput(
                  controller: _titleController,
                  hintText: loc.please_enter_task,
                ),
                verticalMargin16,
                FilledButton(
                  onPressed: () {
                    var uuid = Uuid();
                    ToDo todo = ToDo(
                      id: uuid.v1(),
                      title: _titleController.text,
                      createdAt: DateTime.now(),
                      isDone: false,
                    );
                    context.read<AddToDoCubit>().addToDo(todo);
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: state.status == Status.loading
                      ? CircularProgressIndicator()
                      : Text(loc.add_tasks),
                ),
                SizedBox(height: padding.bottom),
              ],
            ),
          );
        },
      ),
    );
  }
}
