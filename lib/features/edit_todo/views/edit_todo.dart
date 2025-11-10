import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/features/edit_todo/cubit/edit_todo_cubit.dart';
import 'package:todolist/features/todo_list/cubit/todo_list_cubit.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';
import 'package:todolist/widgets/text_input.dart';
import 'package:todolist/widgets/widgets.dart';

class EditTodo extends StatefulWidget {
  const EditTodo({super.key, required this.todo});
  final ToDo todo;

  @override
  State<EditTodo> createState() => _EditTodoState();
}

class _EditTodoState extends State<EditTodo> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();

    controller = TextEditingController(text: widget.todo.title);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final loc = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => EditTodoCubit(repo: context.read<Repo>()),
      child: BlocListener<EditTodoCubit, EditTodoState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == Status.loaded,
        listener: (context, state) {
          context.read<TodoListCubit>().getList();
          context.read<TodoListCubit>().filterdList();
          Navigator.pop(context);
        },
        child: SingleChildScrollView(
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
                loc.please_change_title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF384048),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              verticalMargin16,
              Row(
                children: [
                  Text(
                    loc.please_change_title,
                    style: TextStyle(
                      color: Color(0xFF8090A0),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              verticalMargin8,
              TextInput(controller: controller),
              verticalMargin16,
              BlocBuilder<EditTodoCubit, EditTodoState>(
                buildWhen: (previous, current) =>
                    previous.status != current.status,
                builder: (context, state) {
                  return FilledButton(
                    onPressed: state.status == Status.loading
                        ? null
                        : () {
                            final newTodo = widget.todo.copyWith(
                              title: controller.text,
                            );
                            context.read<EditTodoCubit>().update(newTodo);
                          },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      state.status == Status.loading ? "..." : loc.change,
                    ),
                  );
                },
              ),
              SizedBox(height: padding.bottom),
            ],
          ),
        ),
      ),
    );
  }
}
