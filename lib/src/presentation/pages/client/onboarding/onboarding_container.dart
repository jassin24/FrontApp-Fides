import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:lottie/lottie.dart';

class OnboardingContainer extends StatelessWidget {
  final String texto;
  final String asset;
  final String descripcion;
  final Color color;
  const OnboardingContainer(
      {super.key,
      required this.texto,
      required this.color,
      required this.asset,
      required this.descripcion});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(asset, fit: BoxFit.fill, width: 400, height: 400),
          Text(
            texto,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
          ),
          Text(
            descripcion,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w700, color: gristexto),
          )
        ],
      ),
    );
  }
}
