import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/Propuesta.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignar/bloc/asignar_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/perfil_externo_page.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';

class ContainerPropuesta extends StatelessWidget {
  final double widthcontainer;
  final Propuesta propueta;
  final int idtrabajo;
  final double marginleftrigth;
  final double margintop;
  final bool menu;
  const ContainerPropuesta({
    super.key,
    this.widthcontainer = 253,
    required this.propueta,
    this.marginleftrigth = 5,
    this.margintop = 0,
    this.menu = false,
    required this.idtrabajo,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return Container(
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
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PerfilExternoPage(
                          iduser: propueta.idusuario,
                        )),
              );
            },
            child: Row(
              spacing: 10,
              children: [
                SizedBox(
                  width: 40,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ClipOval(
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/img/user_image.png',
                        image: propueta.imagen,
                        fit: BoxFit.cover,
                        fadeInDuration: const Duration(seconds: 1),
                      ),
                    ),
                  ),
                ),
                Text(
                  propueta.nombre,
                  style: textStyle.titleSmall,
                ),
                Spacer(),
                Text(
                  "Bs ${propueta.costo}",
                  style: TextStyle(color: verdeprimario, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                menu
                    ? PopupMenuButton(
                        itemBuilder: (context) => [
                          const PopupMenuItem(value: 1, child: Text("ver")),
                          const PopupMenuItem(value: 2, child: Text("Asignar trabajador")),
                          const PopupMenuItem(value: 3, child: Text("Eliminar")),
                        ],
                        onSelected: (value) async {},
                      )
                    : Container(),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            propueta.descripcion,
            maxLines: 11,
            textAlign: TextAlign.justify,
          ),
          const SizedBox(
            height: 10,
          ),
          DefaultButton(
            onPressed: () async {
              final bool? confirmed = await showConfirmationDialog(context, propueta.nombre);

              if (confirmed == true) {
                context.read<AsignarBloc>().add(AsignarTrabajo(idtrabajo, propueta.idusuario));
              }
            },
            text: "Asignar",
            margin: const EdgeInsetsGeometry.only(top: 0),
          )
        ],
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
        title: const Text('¿Desea realizar esta asignación?'),
        content: Text("Se asignará el trabajo a: $encabezado"),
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
            child: const Text('Asignar'),
          ),
        ],
      );
    },
  );
}
