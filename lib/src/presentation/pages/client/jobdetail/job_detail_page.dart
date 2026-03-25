import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/favoritos/bloc/client_favorite_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/bloc/postular_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/postular_page.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';
import 'package:url_launcher/url_launcher.dart';

class JobDetailPage extends StatefulWidget {
  late Trabajo trabajo;
  JobDetailPage({super.key, required this.trabajo});

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  @override
  Widget build(BuildContext context) {
    double wi = MediaQuery.of(context).size.width;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalles del Trabajo"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              context.read<ClientHomeBloc>().add(Savejob(widget.trabajo.id!));
              widget.trabajo.guardado = widget.trabajo.guardado == 0 ? 1 : 0;
              setState(() {});
              context.read<ClientFavoriteBloc>().add(LoadSavesJobs());
            },
            icon: widget.trabajo.guardado == 0
                ? const Icon(Icons.bookmark_border_rounded)
                : const Icon(Icons.bookmark_rounded),
          )
        ],
        // El botón de atrás aparece automáticamente aquí
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              child: Column(
                children: [
                  SizedBox(
                    width: 120,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ClipOval(
                        child: FadeInImage.assetNetwork(
                          placeholder: 'assets/img/user_image.png',
                          image: widget.trabajo.imagen!,
                          fit: BoxFit.cover,
                          fadeInDuration: const Duration(seconds: 1),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "${widget.trabajo.nombre!} requiere:",
                    style: TextStyle(
                      color: gristexto,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    widget.trabajo.encabezado,
                    style: TextStyle(fontSize: 25, color: negro, fontWeight: FontWeight.bold),
                    maxLines: 3,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: colors.secondaryContainer,
                        ),
                        padding: const EdgeInsets.all(8),
                        width: (wi / 2) - 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Fecha Límite",
                              style: TextStyle(color: negro),
                            ),
                            Text(
                              "${widget.trabajo.fecha_limite.day}-${widget.trabajo.fecha_limite.month}-${widget.trabajo.fecha_limite.year}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: colors.secondaryContainer,
                        ),
                        padding: const EdgeInsets.all(8),
                        width: (wi / 2) - 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pago",
                              style: TextStyle(color: negro),
                            ),
                            Text(
                              "Bs ${widget.trabajo.pago}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: colors.secondaryContainer,
                        ),
                        padding: const EdgeInsets.all(8),
                        width: (wi / 2) - 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "experiencia",
                              style: TextStyle(color: negro),
                            ),
                            Text(
                              widget.trabajo.experiencia == 1
                                  ? "Con Experiencia"
                                  : "Sin Experiencia",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              "Descripción",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(widget.trabajo.descripcion),
            const SizedBox(
              height: 10,
            ),
            DefaultButton(
              onPressed: () {
                context.read<PostularBloc>().add(PostularInitEvent());
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PostularPage(trabajo: widget.trabajo)),
                );
              },
              text: "Postular",
              margin: const EdgeInsetsGeometry.all(0),
              color: colors.primary,
              textcolor: Colors.white,
            ),
            widget.trabajo.contactar == 1
                ? DefaultButton(
                    onPressed: () async {
                      final Uri _url = Uri.parse(
                          "https://api.whatsapp.com/send/?phone=591${widget.trabajo.celular}");
                      if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
                        throw Exception('No se pudo abrir $_url');
                      }
                    },
                    text: "Contactar",
                    margin: const EdgeInsetsGeometry.only(top: 10),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }
}
