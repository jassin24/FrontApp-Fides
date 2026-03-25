import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/updateper/bloc/updateper_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/updateper/updateper_content.dart';

class UpdateperPage extends StatelessWidget {
  final String descripcion;
  final List<Datum> lista;
  const UpdateperPage({super.key, required this.descripcion, required this.lista});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.all(10),
        child: BlocListener<UpdateperBloc, UpdateperState>(
          listener: (context, state) {
            final response = state.response;
            if (response is ErrorData) {
              Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
            } else if (response is Success) {
              final res = response.data as ResponseStatus;
              Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
              context.read<PerfilesBloc>().add(GetPerfilJob());
            }
          },
          child: BlocBuilder<UpdateperBloc, UpdateperState>(
            builder: (context, state) {
              final response = state.response;
              if (response is Loading) {
                return Stack(
                  children: [
                    UpdateperContent(state, descrip: descripcion, lista: lista),
                    const Center(
                      child: CircularProgressIndicator(),
                    )
                  ],
                );
              }
              return UpdateperContent(state, descrip: descripcion, lista: lista);
            },
          ),
        ),
      ),
    );
  }
}
