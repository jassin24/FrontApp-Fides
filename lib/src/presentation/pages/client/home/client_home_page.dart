import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Container_job.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/publicidad_card_swiper.dart';

class ClientHomePage extends StatelessWidget {
  const ClientHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CustomScrollView(
      slivers: [
        BlocBuilder<ClientHomeBloc, ClientHomeState>(
          builder: (context, state) {
            return SliverAppBar(
              backgroundColor: colors.primary,
              // elevation: 0,
              leading: Padding(
                padding: const EdgeInsetsGeometry.all(5),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: ClipOval(
                    child: FadeInImage.assetNetwork(
                      placeholder: 'assets/img/user_image.png',
                      image: state.user?.imagen ??
                          "https://cdn-icons-png.flaticon.com/512/880/880590.png",
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(seconds: 1),
                    ),
                  ),
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications),
                )
              ],
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hola ${state.user?.nombres}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Que buscas hoy?",
                    style: TextStyle(fontSize: 13),
                  )
                ],
              ),
            );
          },
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return BlocBuilder<ClientHomeBloc, ClientHomeState>(
              builder: (context, state) {
                return GestureDetector(
                  onVerticalDragStart: (details) {
                    context.read<ClientHomeBloc>().add(ClientHomeInitEvent());
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      state.formStatus != FormStatus.valid
                          ? Container(
                              margin: const EdgeInsets.only(top: 10, bottom: 10),
                              alignment: Alignment.center,
                              child: const CircularProgressIndicator(),
                            )
                          : Container(),
                      _RecentPublish("Publicados Recientemente", state.listjobrecent!),
                      state.listjobvenc!.isNotEmpty
                          ? _RecentPublish("Próximos a expirar", state.listjobvenc!)
                          : Container(),
                      PublicidadCardSwiper(publicidad: state.listpublicidad!)
                    ],
                  ),
                );
              },
            );
          }, childCount: 1),
        )
      ],
    );
  }
}

class _RecentPublish extends StatelessWidget {
  final String? title;
  final List<Trabajo> trabajos;

  const _RecentPublish(this.title, this.trabajos);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      height: 231,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title!,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Color(0xff404145),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: trabajos.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return ContainerJob(trabajo: trabajos[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
