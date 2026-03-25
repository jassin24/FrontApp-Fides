import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/main.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/admin/publicidad/publicidad_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/info/Perfil_Page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/asignaciones_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/perfiles_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/profile/bloc/client_profile_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/trabajos_publicados_page.dart';

class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Menú",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<ClientHomeBloc, ClientHomeState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                BlocBuilder<ClientProfileBloc, ClientProfileState>(
                  builder: (context, state) {
                    return state.user != null
                        ? profilePic(context, state.user!.imagen!)
                        : Container();
                  },
                ),
                const SizedBox(height: 20),
                ProfileMenu(
                  text: "Mi Información",
                  icon: Icons.medical_information,
                  press: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PerfilPage()),
                    )
                  },
                ),
                ProfileMenu(
                  text: "Mi Perfil",
                  icon: Icons.person,
                  press: () {
                    context.read<PerfilesBloc>().add(GetPerfilJob());
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PerfilesPage()),
                    );
                  },
                ),
                ProfileMenu(
                  text: "Mis Trabajos Publicados",
                  icon: Icons.work,
                  press: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TrabajosPublicadosPage()),
                    );
                  },
                ),
                ProfileMenu(
                  text: "Trabajos Asignados",
                  icon: Icons.work,
                  press: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AsignacionesPage()),
                    );
                  },
                ),
                state.user!.roles!.length > 1
                    ? ProfileMenu(
                        text: "Publicidad",
                        icon: Icons.info_rounded,
                        press: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const PublicidadPage()),
                          );
                        },
                      )
                    : Container(),
                ProfileMenu(
                  text: "Cerrar Sesión",
                  icon: CupertinoIcons.square_arrow_right_fill,
                  press: () {
                    context.read<ClientHomeBloc>().add(Logout());
                    Navigator.pushAndRemoveUntil(context,
                        MaterialPageRoute(builder: (context) => const MyApp()), (route) => false);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

Widget profilePic(BuildContext context, String imagen) {
  return SizedBox(
    height: 115,
    width: 115,
    child: Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(imagen),
        ),
      ],
    ),
  );
}

class ProfileMenu extends StatelessWidget {
  final String text;
  final VoidCallback? press;
  final IconData icon;
  const ProfileMenu({
    super.key,
    required this.text,
    this.press,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: gristexto,
            spreadRadius: 2,
            blurRadius: 13,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          // foregroundColor: const Color(0xFFFF7643),
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          backgroundColor: blanco,
        ),
        onPressed: press,
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Color(0xFF757575),
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: gristexto,
            ),
          ],
        ),
      ),
    );
  }
}
