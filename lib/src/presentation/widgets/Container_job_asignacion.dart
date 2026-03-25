import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/bloc/asignaciones_bloc.dart';
// import 'package:labolsitadetrabajo/src/presentation/pages/client/asignar/Asignar_Job_Page.dart';
// import 'package:labolsitadetrabajo/src/presentation/pages/client/asignar/bloc/asignar_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/jobdetail/job_detail_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/valoracion/valoracion_page.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';

class ContainerJobAsignacion extends StatelessWidget {
  final double widthcontainer;
  final Trabajo trabajo;
  final double marginleftrigth;
  final double margintop;
  final bool menu;
  const ContainerJobAsignacion({
    super.key,
    this.widthcontainer = 253,
    required this.trabajo,
    this.marginleftrigth = 5,
    this.margintop = 0,
    this.menu = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    final estados = [
      'Eliminado',
      'Activo',
      'Asignado',
      'Proceso de Cancelación',
      'Trabajo Completado',
      'Completar y Valorar Trabajo',
      'Finalizado'
    ];
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => JobDetailPage(trabajo: trabajo)),
        );
      },
      child: Container(
        width: widthcontainer,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: colors.secondaryContainer,
        ),
        margin: EdgeInsets.only(left: marginleftrigth, right: marginleftrigth, top: margintop),
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    SizedBox(
                      width: 40,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: ClipOval(
                          child: FadeInImage.assetNetwork(
                            placeholder: 'assets/img/user_image.png',
                            image: trabajo.imagen!,
                            fit: BoxFit.cover,
                            fadeInDuration: const Duration(seconds: 1),
                          ),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trabajo.nombre!,
                          style: textStyle.titleSmall,
                        ),
                        Text(
                          "Tarija - Bolivia",
                          style: textStyle.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
                menu
                    ? PopupMenuButton(
                        itemBuilder: (context) => trabajo.estado == 2
                            ? [
                                const PopupMenuItem(value: 1, child: Text("ver")),
                                const PopupMenuItem(value: 4, child: Text("Cancelar Trabajo")),
                              ]
                            : trabajo.estado == 3
                                ? [
                                    const PopupMenuItem(value: 1, child: Text("ver")),
                                    // const PopupMenuItem(value: 4, child: Text("Cancelar Trabajo")),
                                  ]
                                : [],
                        onSelected: (value) async {
                          if (value == 1) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => JobDetailPage(trabajo: trabajo)),
                            );
                          } else if (value == 4) {
                            final bool? confirmed =
                                await showConfirmationDialog(context, trabajo.encabezado);

                            if (confirmed == true) {
                              context
                                  .read<TrabajosPublicadosBloc>()
                                  .add(TrabajoCancelConfirm(trabajo.id!));

                              context.read<AsignacionesBloc>().add(TrabajosAsignadosInitEvent());
                            }
                          }
                          // else if (value == 3) {
                          //   final bool? confirmed =
                          //       await showConfirmationDialog(context, trabajo.encabezado);

                          //   if (confirmed == true) {
                          //     context
                          //         .read<TrabajosPublicadosBloc>()
                          //         .add(TrabajoDelete(trabajo.id!));
                          //   }
                          // }
                        },
                      )
                    : Container(),
              ],
            ),
            Row(
              children: [
                SizedBox(
                  width: widthcontainer - (widthcontainer == 253 ? 135 : 135),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trabajo.encabezado,
                        style: textStyle.titleSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        trabajo.dias! > 1
                            ? "Hace ${trabajo.dias} días"
                            : "Hace ${trabajo.dias} día",
                        style: const TextStyle(color: Color(0xff898a89)),
                      )
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 103,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Bs ${trabajo.pago}",
                        style: TextStyle(
                            color: verdeprimario, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        trabajo.estado == null
                            ? "22 postulantes"
                            : "Estado: ${estados[trabajo.estado!]}",
                        style: TextStyle(
                          color: gristexto,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              trabajo.descripcion,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 10,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                  runSpacing: 5,
                  spacing: 5,
                  alignment: WrapAlignment.spaceBetween,
                  children: List.generate(trabajo.listhab!.length, (index) {
                    return Container(
                      decoration:
                          BoxDecoration(color: blanco, borderRadius: BorderRadius.circular(5)),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                      child: Text(trabajo.listhab![index].nombre),
                    );
                  })),
            ),
            menu == true && trabajo.estado == 2
                ? DefaultButton(
                    onPressed: () {
                      context.read<AsignacionesBloc>().add(TrabajoFinalizado(trabajo.id!));
                    },
                    text: "Notificar Finalización del Trabajo",
                    margin: const EdgeInsetsGeometry.only(top: 0),
                    color: verdeprimario,
                    textcolor: Colors.white,
                  )
                : trabajo.estado == 3
                    ? DefaultButton(
                        onPressed: () async {
                          final bool? confirmed =
                              await showConfirmationDialog(context, trabajo.encabezado);

                          if (confirmed == true) {
                            context
                                .read<TrabajosPublicadosBloc>()
                                .add(TrabajoCancelConfirm(trabajo.id!));

                            context.read<AsignacionesBloc>().add(TrabajosAsignadosInitEvent());
                          }
                        },
                        text: "Confirmar Cancelación",
                        margin: const EdgeInsetsGeometry.only(top: 0),
                        color: Colors.red.shade300,
                        textcolor: Colors.white,
                      )
                    : trabajo.estado == 5
                        ? DefaultButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ValoracionPage(id: trabajo.id!)),
                              );
                            },
                            text: "Realizar Valoración",
                            margin: const EdgeInsetsGeometry.only(top: 0),
                            color: verdeprimario,
                            textcolor: Colors.white,
                          )
                        : DefaultButton(
                            onPressed: () {},
                            text: "Esperando Confirmación",
                            margin: const EdgeInsetsGeometry.only(top: 0),
                          ),
          ],
        ),
      ),
    );
  }
}

Future<bool?> showConfirmationDialog(BuildContext context, String encabezado) async {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('¿Desea confirmar la cancelación del trabajo?'),
        content: Text("Se te desasignará del siguiente trabajo: $encabezado"),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text('Confirmar'),
          ),
        ],
      );
    },
  );
}
