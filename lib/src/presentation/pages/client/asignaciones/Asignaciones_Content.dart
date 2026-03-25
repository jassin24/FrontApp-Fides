import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/bloc/asignaciones_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_job_asignacion.dart';

class AsignacionesContent extends StatelessWidget {
  final AsignacionesState state;
  const AsignacionesContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsetsGeometry.all(10),
      child: Column(
        children: [
          BlocBuilder<AsignacionesBloc, AsignacionesState>(
            builder: (context, state) {
              return Expanded(
                child: ListView.builder(
                  itemCount: state.listjobs!.length,
                  scrollDirection: Axis.vertical,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ContainerJobAsignacion(
                      menu: true,
                      widthcontainer: width - 78,
                      trabajo: state.listjobs![index],
                      margintop: 10,
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
