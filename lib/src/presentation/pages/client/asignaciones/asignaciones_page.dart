import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/Asignaciones_Content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/bloc/asignaciones_bloc.dart';

class AsignacionesPage extends StatefulWidget {
  const AsignacionesPage({super.key});

  @override
  State<AsignacionesPage> createState() => _AsignacionesPageState();
}

class _AsignacionesPageState extends State<AsignacionesPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<AsignacionesBloc>().add(TrabajosAsignadosInitEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Trabajos Asignados",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<AsignacionesBloc, AsignacionesState>(
        builder: (context, state) {
          final response = state.response;
          if (response is Loading) {
            return Stack(
              children: [
                AsignacionesContent(state: state),
                const Center(
                  child: CircularProgressIndicator(),
                )
              ],
            );
          }
          return AsignacionesContent(state: state);
        },
      ),
    );
  }
}
