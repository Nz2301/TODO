import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/features/todo_list/todo_list.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/repo/repo.dart';

class App extends StatefulWidget {
  const App({super.key, this.initialLocale});
  final Locale? initialLocale;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale ?? const Locale('en');
  }

  Future<void> _changeLanguage(Locale locale) async {
    setState(() {
      _locale = locale;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => Repo(),
      child: MaterialApp(
        locale: _locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            leading: Icon(Icons.list, size: 24, color: Colors.purple),
            titleSpacing: 0,
            title: Builder(
              builder: (context) {
                final loc = AppLocalizations.of(context)!;
                return Text(loc.todo_list);
              },
            ),
            centerTitle: false,
            actions: [
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'kk') _changeLanguage(const Locale('kk'));
                  if (value == 'en') _changeLanguage(const Locale('en'));
                  if (value == 'ru') _changeLanguage(const Locale('ru'));
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'kk', child: Text('Қазақша')),
                  PopupMenuItem(value: 'en', child: Text('English')),
                  PopupMenuItem(value: 'ru', child: Text('Русский')),
                ],
              ),
            ],
          ),
          body: ToDoViewList(),
        ),
      ),
    );
  }
}
