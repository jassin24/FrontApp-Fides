import 'package:flutter/material.dart';

class DefaultButton extends StatelessWidget {
  final Function() onPressed;
  final String text;
  final Color color;
  final Color textcolor;
  final EdgeInsetsGeometry margin;
  const DefaultButton({super.key, required this.onPressed, required this.text, this.color = Colors.white, this.textcolor = Colors.black, this.margin = const EdgeInsets.only(top: 30, left: 20, right: 20)});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      // alignment: Alignment.center,
      margin: margin,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: color),
        child: Text(
          text,
          style: TextStyle(
            color: textcolor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
