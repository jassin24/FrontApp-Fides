import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/add/bloc/clientadd_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/add/client_add_content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';

class ClientAddPage extends StatelessWidget {
  const ClientAddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Container(
      margin: const EdgeInsets.all(10),
      child: BlocListener<ClientaddBloc, ClientAddState>(
        listener: (context, state) {
          final response = state.response;
          if (response is Success) {
            final res = response.data as ResponseStatus;
            Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
            context.read<TrabajosPublicadosBloc>().add(TrabajosPublicadosInitEvent());
          }
        },
        child: BlocBuilder<ClientaddBloc, ClientAddState>(
          builder: (context, state) {
            final response = state.response;
            if (response is Loading) {
              return Stack(
                children: [
                  ClientAddContent(state),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              );
            }
            return ClientAddContent(state);
          },
        ),
      ),
    ));
  }
}
