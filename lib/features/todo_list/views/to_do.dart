import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todolist/features/add_todo/add_todo.dart';
import 'package:todolist/features/todo_list/cubit/todo_list_cubit.dart';
import 'package:todolist/features/todo_list/views/category.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/repo/repo.dart';
import 'package:todolist/utils/assets.dart';
import 'package:todolist/utils/status.dart';
import 'package:todolist/widgets/bottom_sheet.dart';
import 'package:todolist/widgets/common.dart';
import 'package:todolist/widgets/to_do_card.dart';

class ToDoViewList extends StatelessWidget {
  const ToDoViewList({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => TodoListCubit(repo: context.read<Repo>())..getList(),
      child: Stack(
        children: [
          BlocBuilder<TodoListCubit, TodoListState>(
            builder: (context, state) {
              if (state.status == Status.loaded && state.list.isNotEmpty) {
                context.read<TodoListCubit>().filterdList();

                return Column(
                  children: [
                    Category(
                      onChanged: (value) {
                        context.read<TodoListCubit>().filterdList(
                          number: value,
                        );
                      },
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 100),
                        child: Column(
                          children: [
                            for (var item in state.filterdList)
                              ToDoCard(todo: item),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }

              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(Assets.smallLogo, width: 100, height: 100),
                    verticalMargin16,
                    Text(
                      loc.please_enter_task_info,
                      textAlign: TextAlign.center,
                    ),
                    verticalMargin48,
                  ],
                ),
              );
            },
          ),
          BlocBuilder<TodoListCubit, TodoListState>(
            builder: (context, state) {
              return Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.center,
                  child: FilledButton(
                    onPressed: () {
                      showToDoSheet(
                        context,
                        BlocProvider.value(
                          value: context.read<TodoListCubit>(),
                          child: AddToDo(),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(loc.add_tasks),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
