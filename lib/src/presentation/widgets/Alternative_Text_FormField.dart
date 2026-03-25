import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';

class AlternativeTextFormfield extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String hint;
  final IconData icon;
  final Function()? function;
  final bool? readonly;
  final bool? obscure;
  final int? maxlines;
  final String? initval;
  final int? maxlength;
  final TextInputType? type;
  final List<TextInputFormatter>? formatos;
  final Function(String text) onChanged;
  final String? errorMessage;
  const AlternativeTextFormfield(
      {super.key,
      required this.label,
      required this.hint,
      required this.icon,
      this.function,
      this.initval,
      this.controller,
      this.obscure = false,
      this.maxlines = 1,
      this.maxlength,
      this.readonly = false,
      this.type,
      required this.onChanged,
      this.errorMessage,
      this.formatos});

  @override
  Widget build(BuildContext context) {
    var authOutlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: gristexto),
      borderRadius: const BorderRadius.all(Radius.circular(100)),
    );
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: TextFormField(
        onChanged: (text) {
          onChanged(text);
        },
        obscureText: obscure!,
        initialValue: initval,
        maxLines: maxlines,
        maxLength: maxlength,
        readOnly: readonly!,
        controller: controller,
        keyboardType: type,
        inputFormatters: formatos,
        onTap: function,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          errorText: errorMessage,
          suffixIcon: Container(margin: const EdgeInsets.only(right: 28), child: Icon(icon)),
          hintText: hint,
          label: Text(label),
          border: authOutlineInputBorder,
          enabledBorder: authOutlineInputBorder,
          hintStyle: const TextStyle(color: Color(0xFF757575)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
