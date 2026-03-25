import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/update/Perfil_Update_Page.dart';

class PerfilContent extends StatelessWidget {
  final User? user;
  const PerfilContent(this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 25,
        ),
        user != null ? _profilePic(user!.imagen!) : Container(),
        const SizedBox(
          height: 25,
        ),
        Text(
          "${user?.nombres} ${user?.apellidos}",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Text(
          "${user?.email}",
          style: const TextStyle(fontSize: 15),
        ),
        Text(
          "${user?.ci}",
          style: const TextStyle(fontSize: 15),
        ),
        Text(
          "${user?.celular}",
          style: const TextStyle(fontSize: 15),
        ),
        _profileButton("Editar Información", () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => PerfilUpdatePage(user: user!)),
          );
        }, Icons.edit),
      ],
    );
  }

  Widget _profileButton(String text, VoidCallback? press, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          backgroundColor: blanco,
        ),
        onPressed: press,
        child: Row(
          children: [
            Icon(
              icon,
              size: 25,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Color(0xFF757575),
                  fontWeight: FontWeight.bold,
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

  Widget _profilePic(String imagen) {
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
}
