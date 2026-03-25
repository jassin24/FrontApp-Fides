import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/admin/publicidad/bloc/publicidad_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/utilities/GalleryOrPhotoDialog.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';

class PublicidadContent extends StatelessWidget {
  final PublicidadState state;
  const PublicidadContent(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final publicidad = context.watch<PublicidadBloc>();
    final fecha = state.fecha;
    final titulo = state.titulo;
    final link = state.link;
    TextEditingController dateCtl = TextEditingController();
    dateCtl.text = fecha.value;
    return SingleChildScrollView(
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text("Agregar Publicidad",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25)),
            Text(
              "Selecciona la Imagen y la fecha hasta cuando estará activa la publicidad",
              style: TextStyle(color: gristexto),
              textAlign: TextAlign.center,
            ),
            _profilePic(
                "https://t3.ftcdn.net/jpg/19/13/08/52/360_F_1913085245_UtNbjCigPKbWg5p8y3GC3H4AXMpAY5I8.jpg",
                context),
            AlternativeTextFormfield(
              label: "Titulo",
              hint: "Ingresa un titulo para la Publicidad",
              initval: titulo.value,
              icon: Icons.description,
              maxlength: 150,
              onChanged: publicidad.tituloChanged,
              errorMessage: titulo.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Link",
              hint: "Ingresa el link de la publicidad",
              initval: link.value,
              icon: Icons.description,
              maxlength: 150,
              onChanged: publicidad.linkChanged,
              errorMessage: link.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Fecha límite de publicidad",
              hint: "",
              icon: Icons.date_range,
              readonly: true,
              controller: dateCtl,
              function: () async {
                DateTime? date = DateTime(1900);
                date = await showDatePicker(
                  context: context,
                  initialDate: dateCtl.text == '' ? DateTime.now() : DateTime.parse(dateCtl.text),
                  firstDate: DateTime(1900),
                  lastDate: DateTime(2100),
                  builder: (context, child) => Theme(
                    data: ThemeData().copyWith(
                        colorScheme:
                            ColorScheme.fromSeed(seedColor: verdeprimario, primary: verdeprimario)),
                    child: Container(child: child),
                  ),
                );
                if (date != null) {
                  dateCtl.text =
                      "${date.year}-${date.month < 10 ? "0${date.month}" : date.month}-${date.day < 10 ? '0${date.day}' : date.day}";
                }
                publicidad.fechaChanged(dateCtl.text);
              },
              onChanged: publicidad.fechaChanged,
              errorMessage: fecha.errorMessage,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (fecha.isValid) {
                  context.read<PublicidadBloc>().add(FormSubmit());
                } else {
                  publicidad.fechaChanged(fecha.value);
                }
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: verdeprimario,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
              child: const Text("Añadir Publicidad"),
            )
          ],
        ),
      ),
    );
  }

  Widget _profilePic(String imagen, BuildContext context) {
    return GestureDetector(
      onTap: () {
        GalleryOrPhotoDialog(
          context,
          () {
            context.read<PublicidadBloc>().add(PickImage());
          },
          () {
            context.read<PublicidadBloc>().add(TakePhoto());
          },
        );
      },
      child: SizedBox(
        height: 115,
        width: 115,
        child: AspectRatio(
          aspectRatio: 1,
          child: ClipOval(
            child: state.image != null
                ? Image.file(
                    state.image!,
                    fit: BoxFit.cover,
                  )
                : FadeInImage.assetNetwork(
                    placeholder: 'assets/img/user_image.png',
                    image: imagen,
                    fit: BoxFit.cover,
                    fadeInDuration: const Duration(seconds: 1),
                  ),
          ),
        ),
      ),
    );
  }
}
