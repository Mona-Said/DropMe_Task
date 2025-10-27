import 'package:dropme_task/shared/styles/colors.dart';
import 'package:flutter/material.dart';

Widget defaultButton({
  required String text,
  required VoidCallback onPressed,
}) =>
    Container(
      decoration: BoxDecoration(
          color: mainColor, borderRadius: BorderRadius.circular(10.0)),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      height: 45.0,
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
      ),
    );

Widget cancelButton({
  required String text,
  required VoidCallback onPressed,
}) =>
    Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      height: 45.0,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: mainColor, width: 1.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Text(
          text,
          style: TextStyle(
            color: mainColor,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );

Widget skipButton({required String name, required VoidCallback onPressed}) =>
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0),
      child: TextButton(
          onPressed: onPressed,
          child: Text(
            name,
            style: TextStyle(
                color: mainColor, fontSize: 24.0, fontWeight: FontWeight.bold),
          )),
    );
void navigateAndFinish(
        {required BuildContext context, required Widget widget}) =>
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (BuildContext context) => widget));

void navigateTo({required BuildContext context, required Widget widget}) =>
    Navigator.push(
        context, MaterialPageRoute(builder: (BuildContext context) => widget));
