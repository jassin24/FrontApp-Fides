import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/bloc/postular_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/postular_content.dart';

class PostularPage extends StatelessWidget {
  final Trabajo trabajo;
  const PostularPage({super.key, required this.trabajo});

  @override
  Widget build(BuildContext context) {
    int cont = 0;
    // double wi = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Postular a Trabajo"),
        centerTitle: true,
        // El botón de atrás aparece automáticamente aquí
      ),
      body: SingleChildScrollView(
        child: BlocListener<PostularBloc, PostularState>(
          listener: (context, state) {
            if (state.formStatus == FormStatus.valido) {
              if (cont == 0) {
                Navigator.pop(context);
                context.read<PostularBloc>().add(PostularInitEvent());
                cont++;
              }
            }
          },
          child: BlocBuilder<PostularBloc, PostularState>(
            builder: (context, state) {
              final response = state.response;
              if (response is Loading) {
                return Stack(
                  children: [
                    PostularContent(state, trabajo: trabajo),
                    const Center(
                      child: CircularProgressIndicator(),
                    )
                  ],
                );
              }
              return PostularContent(state, trabajo: trabajo);
            },
          ),
        ),
      ),
    );
  }
}
