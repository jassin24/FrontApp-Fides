import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPublicidad.dart';
import 'package:url_launcher/url_launcher.dart';

class PublicidadCardSwiper extends StatelessWidget {
  final List<Publicidad> publicidad;
  const PublicidadCardSwiper({super.key, required this.publicidad});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 210,
      width: double.infinity,
      child: Swiper(
        viewportFraction: 0.8,
        scale: 0.9,
        autoplay: true,
        pagination: SwiperPagination(
          margin: const EdgeInsets.only(top: 0),
          builder: DotSwiperPaginationBuilder(
            activeColor: colors.primary,
            color: colors.secondary,
          ),
        ),
        itemCount: publicidad.length,
        itemBuilder: (context, index) {
          return _Slide(pub: publicidad[index]);
        },
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Publicidad pub;
  const _Slide({required this.pub});

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 10)),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: InkWell(
        onTap: () async {
          final Uri _url = Uri.parse(pub.link);
          if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
            throw Exception('No se pudo abrir $_url');
          }
        },
        child: DecoratedBox(
          decoration: decoration,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              pub.imagen,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loaddingProgress) {
                if (loaddingProgress != null) {
                  return const DecoratedBox(
                    decoration: BoxDecoration(color: Colors.black12),
                  );
                }
                return child;
              },
            ),
          ),
        ),
      ),
    );
  }
}
