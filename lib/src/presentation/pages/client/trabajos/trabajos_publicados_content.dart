import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_job.dart';

class TrabajosPublicadosContent extends StatelessWidget {
  final TrabajosPublicadosState state;
  const TrabajosPublicadosContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onVerticalDragStart: (details) {
        context.read<TrabajosPublicadosBloc>().add(TrabajosPublicadosInitEvent());
      },
      child: Padding(
        padding: const EdgeInsetsGeometry.all(10),
        child: Column(
          children: [
            state.formStatus != FormStatus.valid
                ? Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 10),
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(),
                  )
                : Container(),
            BlocBuilder<TrabajosPublicadosBloc, TrabajosPublicadosState>(
              builder: (context, state) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.listjobs!.length,
                    scrollDirection: Axis.vertical,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ContainerJob(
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
      ),
    );
  }
}
