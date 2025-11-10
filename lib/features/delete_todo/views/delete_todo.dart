import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/features/delete_todo/cubit/delete_to_do_cubit.dart';
import 'package:todolist/features/todo_list/cubit/todo_list_cubit.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/models/to_do.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/status.dart';
import 'package:todolist/widgets/widgets.dart';

class ToDoDelete extends StatelessWidget {
  const ToDoDelete({super.key, required this.todo});
  final ToDo todo;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => DeleteToDoCubit(repo: context.read<Repo>()),
      child: BlocListener<DeleteToDoCubit, DeleteToDoState>(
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
                loc.do_want_remove,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF384048),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              verticalMargin16,
              BlocBuilder<DeleteToDoCubit, DeleteToDoState>(
                builder: (context, state) {
                  return FilledButton(
                    onPressed: () {
                      context.read<DeleteToDoCubit>().deleteToDo(todo);
                    },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(loc.yes),
                  );
                },
              ),
              verticalMargin8,
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(loc.no),
              ),
              SizedBox(height: MediaQuery.paddingOf(context).bottom),
            ],
          ),
        ),
      ),
    );
  }
}
