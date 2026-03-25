import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/ListDrop.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/add/bloc/clientadd_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/DropdownTextField.dart';

class ClientAddContent extends StatelessWidget {
  final ClientAddState state;
  const ClientAddContent(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final clientaddjob = context.watch<ClientaddBloc>();
    final encabezado = state.encabezado;
    final descripcion = state.descripcion;
    final fecha = state.fecha;
    final experiencia = state.experiencia;
    final contactar = state.contactar;
    final pago = state.pago;
    TextEditingController dateCtl = TextEditingController();
    dateCtl.text = fecha.value;

    // print(res);
    return SingleChildScrollView(
      child: Form(
        key: state.formkey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text("Crear una Oferta Laboral",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25)),
            Text(
              "Completa el formulario para poder publicar el requerimiento de personal",
              style: TextStyle(color: gristexto),
              textAlign: TextAlign.center,
            ),
            AlternativeTextFormfield(
              label: 'Encabezado',
              hint: "Ingrese el encabezado del anuncio",
              icon: Icons.title,
              maxlength: 100,
              onChanged: clientaddjob.encabezadoChanged,
              errorMessage: encabezado.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Descripción",
              hint: "Ingresa la descripción del trabajo",
              icon: Icons.description,
              maxlength: 500,
              maxlines: 3,
              onChanged: clientaddjob.descripcionChanged,
              errorMessage: descripcion.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Fecha límite de anuncio",
              hint: "",
              icon: Icons.date_range,
              readonly: true,
              controller: dateCtl,
              function: () async {
                DateTime? date = DateTime(1900);
                date = await showDatePicker(
                  context: context,
                  initialDate: dateCtl.text == '' ? DateTime.now() : DateTime.parse(dateCtl.text),
                  firstDate: DateTime(1900),
                  lastDate: DateTime(2100),
                  builder: (context, child) => Theme(
                    data: ThemeData().copyWith(
                        colorScheme:
                            ColorScheme.fromSeed(seedColor: verdeprimario, primary: verdeprimario)),
                    child: Container(child: child),
                  ),
                );
                if (date != null) {
                  dateCtl.text =
                      "${date.year}-${date.month < 10 ? "0${date.month}" : date.month}-${date.day < 10 ? '0${date.day}' : date.day}";
                }
                clientaddjob.fechaChanged(dateCtl.text);
              },
              onChanged: clientaddjob.fechaChanged,
              errorMessage: fecha.errorMessage,
            ),
            DropdowTextField(
              icon: Icons.work_history,
              label: 'Experiencia',
              lista: [
                ListDrop.new(label: 'Con experiencia', value: '1'),
                ListDrop.new(label: "sin experiencia", value: '0')
              ],
              onChanged: clientaddjob.experienciaChanged,
              errorMessage: experiencia.errorMessage,
            ),
            DropdowTextField(
              icon: Icons.contact_phone,
              label: 'Contactar',
              lista: [
                ListDrop.new(label: 'Que me contacte por información', value: '1'),
                ListDrop.new(label: "Yo me contactaré con ellos", value: '0')
              ],
              onChanged: clientaddjob.contactarChanged,
              errorMessage: contactar.errorMessage,
            ),
            AlternativeTextFormfield(
              label: "Pago",
              hint: "Ingrese el monto a pagar",
              icon: Icons.monetization_on,
              maxlength: 7,
              type: TextInputType.number,
              formatos: [
                FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d{0,2})')),
              ],
              onChanged: clientaddjob.pagoChanged,
              errorMessage: pago.errorMessage,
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
                        margin: const EdgeInsets.only(right: 28), child: Icon(Icons.label)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: gristexto),
                      borderRadius: const BorderRadius.all(Radius.circular(40)),
                    ),
                  ),
                  child: StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                      return state.listahab != null
                          ? BlocListener<ClientaddBloc, ClientAddState>(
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
                                            .read<ClientaddBloc>()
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
                if (encabezado.value.isNotEmpty &&
                    descripcion.value.isNotEmpty &&
                    fecha.value.isNotEmpty &&
                    experiencia.value.isNotEmpty &&
                    contactar.value.isNotEmpty &&
                    pago.value.isNotEmpty) {
                  context.read<ClientaddBloc>().add(FormSubmit());
                } else {
                  clientaddjob.encabezadoChanged(encabezado.value);
                  clientaddjob.descripcionChanged(descripcion.value);
                  clientaddjob.fechaChanged(fecha.value);
                  clientaddjob.experienciaChanged(experiencia.value);
                  clientaddjob.contactarChanged(contactar.value);
                  clientaddjob.pagoChanged(pago.value);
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
              child: const Text("Crear Anuncio"),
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
              return BlocListener<ClientaddBloc, ClientAddState>(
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
                                "Selecciona las habilidades que buscas",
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
                                        .read<ClientaddBloc>()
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
