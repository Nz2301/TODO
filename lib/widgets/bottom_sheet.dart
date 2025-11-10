import 'package:flutter/material.dart';

void showToDoSheet(BuildContext context, Widget child) {
  showModalBottomSheet(
    shape: const OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(18),
        topRight: Radius.circular(18),
      ),
    ),
    backgroundColor: Colors.white,
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (context) {
      return Padding(padding: MediaQuery.viewInsetsOf(context), child: child);
    },
  );
}
