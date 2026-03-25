import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/info/Perfil_Content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/info/bloc/perfil_info_bloc.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Información de perfil",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<PerfilInfoBloc, PerfilInfoState>(
        builder: (context, state) {
          return PerfilContent(
            state.user,
          );
        },
      ),
    );
  }
}
