import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/trabajos_publicados_content.dart';

class TrabajosPublicadosPage extends StatelessWidget {
  const TrabajosPublicadosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Trabajos publicados",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<TrabajosPublicadosBloc, TrabajosPublicadosState>(
        builder: (context, state) {
          final response = state.response;
          if (response is Loading) {
            return Stack(
              children: [
                TrabajosPublicadosContent(
                  state: state,
                ),
                const Center(
                  child: CircularProgressIndicator(),
                )
              ],
            );
          }
          return TrabajosPublicadosContent(state: state);
        },
      ),
    );
  }
}
