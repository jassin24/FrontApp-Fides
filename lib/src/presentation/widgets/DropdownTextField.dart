import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/domain/models/ListDrop.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';

class DropdowTextField extends StatelessWidget {
  final IconData icon;
  final String label;
  final List<ListDrop> lista;
  final Function(String text) onChanged;
  final String? errorMessage;
  const DropdowTextField(
      {super.key,
      required this.icon,
      required this.label,
      required this.onChanged,
      this.errorMessage,
      required this.lista});

  @override
  Widget build(BuildContext context) {
    var authOutlineInputBorder = OutlineInputBorder(
      borderSide: BorderSide(color: gristexto),
      borderRadius: const BorderRadius.all(Radius.circular(100)),
    );
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: DropdownButtonFormField(
        onChanged: (text) {
          onChanged(text!);
        },
        items: lista.map((ListDrop item) {
          return DropdownMenuItem(
            value: item.value,
            child: Text(item.label),
          );
        }).toList(),
        decoration: InputDecoration(
          errorText: errorMessage,
          suffixIcon: Container(margin: const EdgeInsets.only(right: 15), child: Icon(icon)),
          // hintText: hint,
          label: Text(
            label,
          ),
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
