import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/ListDrop.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/search/bloc/client_search_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_job.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/DropdownTextField.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/publicidad_card_swiper.dart';

class ClientSearchContent extends StatelessWidget {
  final ClientSearchState state;
  const ClientSearchContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final username = TextEditingController();
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: width - 70,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: verdeclaro, borderRadius: BorderRadius.circular(30)),
              child: TextFormField(
                onFieldSubmitted: (value) {
                  context.read<ClientSearchBloc>().add(SearchJobs(value));
                },
                controller: username,
                decoration: InputDecoration(
                    hintText: 'Buscar',
                    border: InputBorder.none,
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      size: 28.0,
                    ),
                    suffixIcon: username.text != ''
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: username.clear,
                          )
                        : null),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: IconButton(
                iconSize: 30,
                onPressed: () {
                  modalbottomsheet(context);
                },
                icon: const Icon(CupertinoIcons.slider_horizontal_3),
              ),
            )
          ],
        ),
        Text(
          "Resultado de ${state.search}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Color(0xff404145),
          ),
        ),
        BlocBuilder<ClientSearchBloc, ClientSearchState>(
          builder: (context, state) {
            final clientaddjob = context.watch<ClientHomeBloc>();
            return Expanded(
              child: ListView.builder(
                itemCount: state.listjobs!.length,
                scrollDirection: Axis.vertical,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final mostrarWidget = (index + 1) % 10 == 0;
                  return Column(
                    children: [
                      ContainerJob(
                        widthcontainer: width - 30,
                        trabajo: state.listjobs![index],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      mostrarWidget ||
                              (state.listjobs!.length - 1 == index && state.listjobs!.length < 10)
                          ? PublicidadCardSwiper(publicidad: clientaddjob.state.listpublicidad!)
                          : Container(),
                      state.listjobs!.length - 1 == index && state.mostrar == true
                          ? DefaultButton(
                              margin: const EdgeInsetsGeometry.only(top: 10, bottom: 10),
                              onPressed: () {
                                context.read<ClientSearchBloc>().add(ShowMore(username.text));
                              },
                              text: "Mostrar más",
                              color: verdeprimario,
                              textcolor: blanco,
                            )
                          : Container()
                    ],
                  );
                },
              ),
            );
          },
        )
      ],
    );
  }

  Future<dynamic> modalbottomsheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return BlocListener<ClientSearchBloc, ClientSearchState>(
                listener: (context, state) {
                  if (state.listahab?.length != state.listhabsel?.length) {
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
                        const Text(
                          "Selecciona las habilidades que buscas",
                          maxLines: 2,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        DropdowTextField(
                          icon: Icons.work_history,
                          label: 'Experiencia',
                          lista: [
                            ListDrop(label: 'Todos', value: '2'),
                            ListDrop(label: 'Con experiencia', value: '1'),
                            ListDrop(label: "sin experiencia", value: '0')
                          ],
                          onChanged: (values) {
                            context.read<ClientSearchBloc>().add(ExperienciaChanged(values));
                          },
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
