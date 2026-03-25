import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/favoritos/bloc/client_favorite_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_job.dart';

class ClientFavoritePage extends StatelessWidget {
  const ClientFavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Trabajos Guardados",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            BlocBuilder<ClientFavoriteBloc, ClientFavoriteState>(
              builder: (context, state) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.listjobs!.length,
                    scrollDirection: Axis.vertical,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ContainerJob(
                        trabajo: state.listjobs![index],
                        margintop: 10,
                      );
                    },
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
