import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/bloc/asignaciones_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/valoracion/bloc/valoracion_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';

class ValoracionPage extends StatefulWidget {
  final int id;
  const ValoracionPage({super.key, required this.id});

  @override
  State<ValoracionPage> createState() => _ValoracionPageState();
}

double comunicacion = 0;
double puntualidad = 0;
double honestidad = 0;

class _ValoracionPageState extends State<ValoracionPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    comunicacion = 0;
    puntualidad = 0;
    honestidad = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Valoración",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocListener<ValoracionBloc, ValoracionState>(
        listener: (context, state) {
          final response = state.response;
          if (response is Success) {
            context.read<TrabajosPublicadosBloc>().add(TrabajosPublicadosInitEvent());
            context.read<AsignacionesBloc>().add(TrabajosAsignadosInitEvent());
          }
        },
        child: BlocBuilder<ValoracionBloc, ValoracionState>(
          builder: (context, state) {
            return Container(
              padding: const EdgeInsets.all(15),
              alignment: Alignment.center,
              child: Column(
                children: [
                  const Text(
                    "Realiza la valoración para el empleador o trabajador que realizó el trabajo",
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(
                    height: 90,
                  ),
                  Text(
                    "Valoración por Comunicación: $comunicacion",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  RatingBar.builder(
                    initialRating: comunicacion,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        comunicacion = rating;
                      });
                    },
                  ),
                  Text(
                    "Valoración por Puntualidad: $puntualidad",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  RatingBar.builder(
                    initialRating: puntualidad,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        puntualidad = rating;
                      });
                    },
                  ),
                  Text(
                    "Valoración por Honestidad: $honestidad",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  RatingBar.builder(
                    initialRating: honestidad,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        honestidad = rating;
                      });
                    },
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  DefaultButton(
                    onPressed: () {
                      context
                          .read<ValoracionBloc>()
                          .add(FormSubmit(widget.id, comunicacion, puntualidad, honestidad));
                    },
                    text: "Enviar Valoración",
                    color: verdeprimario,
                    textcolor: Colors.white,
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
