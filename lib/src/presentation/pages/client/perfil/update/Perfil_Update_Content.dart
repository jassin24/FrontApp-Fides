import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/update/bloc/perfil_update_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/utilities/GalleryOrPhotoDialog.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';

class PerfilUpdateContent extends StatelessWidget {
  final User? user;
  final PerfilUpdateState state;
  const PerfilUpdateContent(this.state, this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    final perfil = context.watch<PerfilUpdateBloc>();
    final nombres = perfil.state.nombres;
    final apellidos = perfil.state.apellidos;
    final celular = perfil.state.celular;
    final ci = perfil.state.ci;
    final email = perfil.state.email;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Form(
        key: state.formKey,
        child: Column(
          children: [
            user != null ? _profilePic(user!.imagen!, context) : Container(),
            AlternativeTextFormfield(
              label: "Nombres",
              hint: "Nombres",
              initval: user?.nombres,
              readonly: true,
              icon: Icons.person,
              onChanged: perfil.nombreChanged,
              errorMessage: nombres.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Apellidos",
              hint: "Apellidos",
              initval: user?.apellidos,
              readonly: true,
              icon: Icons.person_rounded,
              onChanged: perfil.apellidosChanged,
              errorMessage: apellidos.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Ci",
              hint: "Ci",
              readonly: true,
              initval: user?.ci,
              icon: Icons.card_membership,
              onChanged: perfil.ciChanged,
              errorMessage: ci.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Celular",
              hint: "Celular",
              initval: user?.celular,
              icon: Icons.phone,
              onChanged: perfil.celularChanged,
              errorMessage: celular.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Email",
              hint: "Email",
              initval: user?.email,
              icon: Icons.email_rounded,
              onChanged: perfil.emailChanged,
              errorMessage: email.errorMessage,
            ),
            const SizedBox(
              height: 15,
            ),
            ElevatedButton(
              onPressed: () {
                if (nombres.value.isNotEmpty &&
                    apellidos.value.isNotEmpty &&
                    celular.value.isNotEmpty &&
                    ci.value.isNotEmpty &&
                    email.value.isNotEmpty) {
                  context.read<PerfilUpdateBloc>().add(FormSubmit());
                } else {
                  perfil.nombreChanged(nombres.value);
                  perfil.apellidosChanged(apellidos.value);
                  perfil.celularChanged(celular.value);
                  perfil.ciChanged(ci.value);
                  perfil.emailChanged(email.value);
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
              child: const Text("Actualizar Información"),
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
            context.read<PerfilUpdateBloc>().add(PickImage());
          },
          () {
            context.read<PerfilUpdateBloc>().add(TakePhoto());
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
