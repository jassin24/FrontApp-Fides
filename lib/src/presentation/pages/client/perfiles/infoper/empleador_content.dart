import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';

class EmpleadorContent extends StatelessWidget {
  final PerfilesState perfil;
  const EmpleadorContent({super.key, required this.perfil});

  @override
  Widget build(BuildContext context) {
    String comunicacion = perfil.empleador?.trabajosterminados != null
        ? perfil.empleador?.trabajosterminados != 0
            ? (double.parse(perfil.empleador!.comunicacion) /
                    double.parse(perfil.empleador!.trabajosterminados.toString()))
                .toStringAsFixed(1)
            : '0'
        : '0';
    String puntualidad = perfil.empleador?.trabajosterminados != null
        ? perfil.empleador?.trabajosterminados != 0
            ? (double.parse(perfil.empleador!.puntualidad) /
                    double.parse(perfil.empleador!.trabajosterminados.toString()))
                .toStringAsFixed(1)
            : '0'
        : '0';
    String honestidad = perfil.empleador?.trabajosterminados != null
        ? perfil.empleador?.trabajosterminados != 0
            ? (double.parse(perfil.empleador!.honestidad) /
                    double.parse(perfil.empleador!.trabajosterminados.toString()))
                .toStringAsFixed(1)
            : '0'
        : '0';
    return Container(
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 15,
          ),
          Text(
            "Trabajos Terminados: ${perfil.empleador?.trabajosterminados}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(),
              estellas(context, double.parse(comunicacion), "Comunicación"),
              estellas(context, double.parse(puntualidad), "Puntualidad"),
              const SizedBox()
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          estellas(context, double.parse(honestidad), "Honestidad"),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}

@override
Widget estellas(BuildContext context, double cantidad, String nombre) {
  return Column(
    children: [
      Text(
        "$nombre: $cantidad",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      RatingBar.builder(
        initialRating: cantidad,
        minRating: 1,
        direction: Axis.horizontal,
        itemSize: 25,
        allowHalfRating: true,
        ignoreGestures: true,
        itemCount: 5,
        itemBuilder: (context, _) => const Icon(
          Icons.star,
          color: Colors.amber,
        ),
        onRatingUpdate: (rating) {},
      ),
    ],
  );
}
