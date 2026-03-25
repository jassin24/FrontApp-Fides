import 'package:flutter/material.dart';

class DefaultTextfield extends StatelessWidget {
  final Function(String text) onChanged;
  final String text;
  final String? initialValue;
  final String? errorMessage;
  final bool? obscure;
  final IconData icon;
  final EdgeInsets margin;
  final String? Function(String?)? validator;
  final Color backgroundColor;

  const DefaultTextfield({
    super.key,
    required this.text,
    required this.onChanged,
    required this.icon,
    this.errorMessage,
    this.obscure = false,
    this.margin = const EdgeInsets.only(left: 20, right: 20),
    this.validator,
    this.backgroundColor = Colors.white,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 40,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: TextFormField(
        onChanged: (text) {
          onChanged(text);
        },
        initialValue: initialValue ?? "",
        obscureText: obscure!,
        validator: validator,
        decoration: InputDecoration(
          label: Text(text),
          border: InputBorder.none,
          prefixIcon: Container(
            margin: const EdgeInsets.only(top: 10),
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              children: [
                Icon(icon),
                Container(
                  // height: 20,
                  width: 1,
                  color: Colors.grey,
                )
              ],
            ),
          ),
          errorText: errorMessage,
        ),
      ),
    );
  }
}
