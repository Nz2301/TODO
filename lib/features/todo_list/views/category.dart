import 'package:flutter/material.dart';
import 'package:todolist/l10n/app_localizations.dart';
import 'package:todolist/widgets/common.dart';

class Category extends StatefulWidget {
  const Category({super.key, required this.onChanged});
  final ValueChanged onChanged;

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  int active = 1;

  ButtonStyle _btnStyle({Color? color}) {
    return OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: const BorderSide(color: Color(0xff6362f9)),
      backgroundColor: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: leftPadding16 + bottomPadding8,
      alignment: Alignment.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            OutlinedButton(
              onPressed: () {
                setState(() {
                  active = 1;
                });
                widget.onChanged(active);
              },
              style: _btnStyle(color: active == 1 ? Color(0xffe5e3ff) : null),
              child: Text(loc.all),
            ),
            horizontalMargin8,
            OutlinedButton(
              onPressed: () {
                setState(() {
                  active = 2;
                });
                widget.onChanged(active);
              },
              style: _btnStyle(color: active == 2 ? Color(0xffe5e3ff) : null),
              child: Text(loc.done),
            ),
            horizontalMargin8,
            OutlinedButton(
              onPressed: () {
                setState(() {
                  active = 3;
                });
                widget.onChanged(active);
              },
              style: _btnStyle(color: active == 3 ? Color(0xffe5e3ff) : null),
              child: Text(loc.not_done),
            ),
          ],
        ),
      ),
    );
  }
}
