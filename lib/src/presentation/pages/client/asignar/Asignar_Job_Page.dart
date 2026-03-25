import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignar/bloc/asignar_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_propuesta.dart';

class AsignarJobPage extends StatelessWidget {
  final int id;
  const AsignarJobPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    int cont = 0;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Selección de Trabajador"),
        centerTitle: true,
      ),
      body: BlocListener<AsignarBloc, AsignarState>(
        listener: (context, state) {
          if (cont == 0) {
            if (state.status == "OK") {
              Navigator.pop(context);
              cont++;
            }
          }
        },
        child: BlocBuilder<AsignarBloc, AsignarState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.listpropuestas!.length,
                      scrollDirection: Axis.vertical,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return ContainerPropuesta(
                          propueta: state.listpropuestas![index],
                          margintop: 10,
                          idtrabajo: id,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
