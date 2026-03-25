import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/empleador_content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/trabajador_content.dart';

class PerfilExternoPage extends StatefulWidget {
  final int iduser;
  const PerfilExternoPage({super.key, required this.iduser});

  @override
  State<PerfilExternoPage> createState() => _PerfilExternoPageState();
}

class _PerfilExternoPageState extends State<PerfilExternoPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<PerfilesBloc>().add(GetOtherPerfil(value: widget.iduser));
    });
  }

  @override
  Widget build(BuildContext context) {
    final perfil = context.watch<PerfilesBloc>();
    return Scaffold(
      appBar: AppBar(
        actions: [],
      ),
      body: BlocBuilder<PerfilesBloc, PerfilesState>(
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.all(15),
            width: double.infinity,
            child: GestureDetector(
              onVerticalDragStart: (details) {
                context.read<PerfilesBloc>().add(GetPerfilJob());
              },
              child: Column(
                children: [
                  state.formStatus != FormStatus.valid
                      ? Container(
                          margin: const EdgeInsets.only(top: 10, bottom: 10),
                          alignment: Alignment.center,
                          child: const CircularProgressIndicator(),
                        )
                      : Container(),
                  state.otheruser != null ? _profilePic(state.otheruser!.imagen!) : Container(),
                  Text(
                    "${state.otheruser?.nombres} ${state.otheruser?.apellidos}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          perfil.indiceChanged(0);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              state.indice == 0 ? Colors.green.shade700 : verdeprimario,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            bottomLeft: Radius.circular(15),
                          )),
                        ),
                        child: const Text(
                          "Trabajador",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          perfil.indiceChanged(1);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              state.indice == 1 ? Colors.green.shade700 : verdeprimario,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                            topRight: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          )),
                        ),
                        child: const Text(
                          "Empleador",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  state.indice == 0
                      ? TrabajadorContent(
                          perfil: state,
                          mostrar: false,
                        )
                      : EmpleadorContent(perfil: state),
                ],
              ),
            ),
          );
        },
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
