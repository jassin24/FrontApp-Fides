import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/updateper/updateper_page.dart';

class TrabajadorContent extends StatelessWidget {
  final bool? mostrar;
  final PerfilesState perfil;
  const TrabajadorContent({super.key, required this.perfil, this.mostrar = true});

  @override
  Widget build(BuildContext context) {
    String comunicacion = perfil.trabajador?.trabajosterminados != null
        ? perfil.trabajador?.trabajosterminados != 0
            ? (double.parse(perfil.trabajador!.comunicacion) /
                    double.parse(perfil.trabajador!.trabajosterminados.toString()))
                .toStringAsFixed(2)
            : '0'
        : '0';
    String puntualidad = perfil.trabajador?.trabajosterminados != null
        ? perfil.trabajador?.trabajosterminados != 0
            ? (double.parse(perfil.trabajador!.puntualidad) /
                    double.parse(perfil.trabajador!.trabajosterminados.toString()))
                .toStringAsFixed(1)
            : '0'
        : '0';
    String honestidad = perfil.trabajador?.trabajosterminados != null
        ? perfil.trabajador?.trabajosterminados != 0
            ? (double.parse(perfil.trabajador!.honestidad) /
                    double.parse(perfil.trabajador!.trabajosterminados.toString()))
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
            "Trabajos Terminados: ${perfil.trabajador?.trabajosterminados}",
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
          const Text(
            "Descripción:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Text(
            "${perfil.trabajador?.descripcion}",
            textAlign: TextAlign.justify,
          ),
          const Text(
            "Habilidades:",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          perfil.trabajador?.habilidades != null
              ? Wrap(
                  runSpacing: 5,
                  spacing: 5,
                  alignment: WrapAlignment.spaceBetween,
                  children: List.generate(perfil.trabajador!.habilidades.length, (index) {
                    return Container(
                      decoration: BoxDecoration(
                          color: blanco,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: const [
                            BoxShadow(
                              color: Color.fromRGBO(0, 0, 0, 0.16),
                              blurRadius: 6,
                              spreadRadius: 0,
                              offset: Offset(0, 3),
                            ),
                            BoxShadow(
                              color: Color.fromRGBO(0, 0, 0, 0.23),
                              blurRadius: 6,
                              spreadRadius: 0,
                              offset: Offset(0, 3),
                            )
                          ]),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                      child: Text(perfil.trabajador!.habilidades[index].nombre),
                    );
                  }))
              : Container(),
          const SizedBox(
            height: 10,
          ),
          mostrar == true
              ? ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => UpdateperPage(
                                descripcion: perfil.trabajador!.descripcion,
                                lista: perfil.trabajador!.habilidades,
                              )),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: verdeprimario,
                  ),
                  child: const Text(
                    "Editar Información de trabajador",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : Container(),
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
