import 'package:flutter/material.dart';

Widget customButton({
  required BuildContext context,
  required String text,
  required VoidCallback onPressed,
  double height = 50,
  Color backgroundColor = Colors.white,
  Color textColor = Colors.black,
}) {
  return SizedBox(
    width: MediaQuery.of(context).size.width, // full width
    height: height,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
  );
}
