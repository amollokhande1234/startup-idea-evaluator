import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar(
  BuildContext context,
  String title,
  bool backIcon, {
  String? leadingPath,
  Color? leadingColor,
  String? trailingPath,
  Color? trailingColor,
  double? value,
  VoidCallback? onTap,
}) {
  return AppBar(
    backgroundColor: Colors.black45,

    leading:
        leadingPath != null
            ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                leadingPath,
                color: leadingColor,
                width: 12,
                height: 12,
              ),
            )
            : IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
    title: Text(
      title,
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    automaticallyImplyLeading: backIcon,

    actions: [
      if (trailingPath != null)
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: GestureDetector(
            onTap: onTap,
            child: Image.asset(
              trailingPath,
              color: trailingColor,
              width: value ?? 24,
              height: value ?? 24,
            ),
          ),
        ),
    ],
  );
}
