import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/info/bloc/perfil_info_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/update/Perfil_Update_Content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/update/bloc/perfil_update_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/profile/bloc/client_profile_bloc.dart';

class PerfilUpdatePage extends StatefulWidget {
  final User user;
  const PerfilUpdatePage({super.key, required this.user});

  @override
  State<PerfilUpdatePage> createState() => _PerfilUpdatePageState();
}

class _PerfilUpdatePageState extends State<PerfilUpdatePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PerfilUpdateBloc>().add(PerfilUpdateInitEvent(user: widget.user));
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Lógica al presionar atrás (ej. mostrar diálogo)
        print("Botón atrás presionado");
        Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Actualiza tu información",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocListener<PerfilUpdateBloc, PerfilUpdateState>(
          listener: (context, state) {
            final response = state.response;
            if (response is ErrorData) {
              Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_LONG);
            } else if (response is Success) {
              User user = response.data as User;
              Fluttertoast.showToast(msg: "Actualizacion exitosa", toastLength: Toast.LENGTH_LONG);
              context.read<PerfilUpdateBloc>().add(UpdateUserSession(user: user));
              Future.delayed(const Duration(seconds: 1), () {
                context.read<PerfilInfoBloc>().add(GetUserInfo());
                context.read<ClientHomeBloc>().add(ActualizaInfo());
                context.read<ClientProfileBloc>().add(GetUserInfoProfile());
              });
            }
          },
          child: BlocBuilder<PerfilUpdateBloc, PerfilUpdateState>(
            builder: (context, state) {
              final response = state.response;
              if (response is Loading) {
                return Stack(
                  children: [
                    PerfilUpdateContent(state, widget.user),
                    const Center(
                      child: CircularProgressIndicator(),
                    )
                  ],
                );
              }
              return PerfilUpdateContent(state, widget.user);
            },
          ),
        ),
      ),
    );
  }
}
