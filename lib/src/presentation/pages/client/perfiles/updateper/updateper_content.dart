import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/updateper/bloc/updateper_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';

class UpdateperContent extends StatelessWidget {
  final UpdateperState state;
  final String descrip;
  final List<Datum> lista;
  const UpdateperContent(this.state, {super.key, required this.descrip, required this.lista});

  @override
  Widget build(BuildContext context) {
    final clientaddjob = context.watch<UpdateperBloc>();
    final descripcion = state.descripcion;

    return SingleChildScrollView(
      child: Form(
        key: state.formkey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text("Editar información",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25)),
            Text(
              "Completa el formulario para actualizar la información del perfil de trabajador",
              style: TextStyle(color: gristexto),
              textAlign: TextAlign.center,
            ),
            AlternativeTextFormfield(
              label: "Descripción",
              hint: "Ingresa la descripción del trabajo",
              initval: descrip,
              icon: Icons.description,
              maxlength: 500,
              maxlines: 3,
              onChanged: clientaddjob.descripcionChanged,
              errorMessage: descripcion.errorMessage,
            ),
            InkWell(
              onTap: () {
                modalbottomsheet(context);
              },
              child: SizedBox(
                width: double.infinity,
                child: InputDecorator(
                  decoration: InputDecoration(
                    label: const Text("Habilidades - Etiquetas"),
                    suffixIcon: Container(
                        margin: const EdgeInsets.only(right: 28), child: const Icon(Icons.label)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: gristexto),
                      borderRadius: const BorderRadius.all(Radius.circular(40)),
                    ),
                  ),
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      if (state.listahab != null) {
                        context.read<UpdateperBloc>().add(Chargedata(descrip, lista));
                      }
                      return state.listahab != null
                          ? BlocListener<UpdateperBloc, UpdateperState>(
                              listener: (context, state) {
                                if (state.listahab?.length != state.listhabsel.length) {
                                  setState(() {});
                                }
                              },
                              child: Wrap(
                                spacing: 5,
                                children: List.generate(state.listhabsel.length, (index) {
                                  return FilterChip(
                                      label: Text(state.listhabsel[index].nombre),
                                      selected: state.listhabsel[index].sel == 1 ? true : false,
                                      onSelected: (bool val) {
                                        state.listhabsel[index].sel = val ? 1 : 0;
                                        context
                                            .read<UpdateperBloc>()
                                            .add(Changeselect(state.listahab!));
                                        setState(() {});
                                      });
                                }),
                              ),
                            )
                          : Container();
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (descripcion.value.isNotEmpty) {
                  context.read<UpdateperBloc>().add(FormSubmit());
                } else {
                  clientaddjob.descripcionChanged(descripcion.value);
                }
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: verdeprimario,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
              child: const Text("Actualizar Información"),
            )
          ],
        ),
      ),
    );
  }

  Future<dynamic> modalbottomsheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return BlocListener<UpdateperBloc, UpdateperState>(
                listener: (context, state) {
                  if (state.listahab?.length != state.listhabsel.length) {
                    setState(() {});
                  }
                },
                child: SizedBox(
                  width: double.infinity,
                  height: 400,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              const Text(
                                "Selecciona tus habilidades",
                                maxLines: 2,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("Cerrar"),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Wrap(
                            spacing: 5,
                            children: List.generate(state.listahab!.length, (index) {
                              return FilterChip(
                                  label: Text(state.listahab![index].nombre),
                                  selected: state.listahab![index].sel == 1 ? true : false,
                                  onSelected: (bool val) {
                                    state.listahab![index].sel = val ? 1 : 0;
                                    context
                                        .read<UpdateperBloc>()
                                        .add(Changeselect(state.listahab!));
                                    setState(() {});
                                  });
                            }),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        });
  }
}
