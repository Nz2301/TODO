// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get todo_list => 'To do list';

  @override
  String get all => 'All';

  @override
  String get done => 'Done';

  @override
  String get not_done => 'Not done';

  @override
  String get add_tasks => 'Add tasks';

  @override
  String get please_enter_task => 'Please enter task';

  @override
  String get please_enter_task_info =>
      'Please enter a task to manage your day efficiently.';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get enter => 'Enter';

  @override
  String get change => 'Change';

  @override
  String get please_change_title => 'Please change title';

  @override
  String get do_want_remove => 'Do you want to remove?';
}
