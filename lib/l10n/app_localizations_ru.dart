// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get todo_list => 'Список задач';

  @override
  String get all => 'Все';

  @override
  String get done => 'Выполнено';

  @override
  String get not_done => 'Не выполнено';

  @override
  String get add_tasks => 'Добавить задачу';

  @override
  String get please_enter_task => 'Пожалуйста, введите задачу';

  @override
  String get please_enter_task_info =>
      'Пожалуйста, введите задачу, чтобы эффективно управлять своим днем.';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get enter => 'Ввести';

  @override
  String get change => 'Изменить';

  @override
  String get please_change_title => 'Пожалуйста, измените заголовок';

  @override
  String get do_want_remove => 'Хотите удалить?';
}
