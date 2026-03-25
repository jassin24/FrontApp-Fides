import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/admin/publicidad/bloc/publicidad_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/admin/publicidad/publicidad_content.dart';

class PublicidadPage extends StatelessWidget {
  const PublicidadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.all(10),
        child: BlocBuilder<PublicidadBloc, PublicidadState>(
          builder: (context, state) {
            final response = state.response;
            if (response is Loading) {
              return Stack(
                children: [
                  PublicidadContent(state),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              );
            }
            return PublicidadContent(state);
          },
        ),
      ),
    );
  }
}
