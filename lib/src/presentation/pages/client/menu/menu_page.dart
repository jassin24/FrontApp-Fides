import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/add/client_add_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/favoritos/client_favorite_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/client_home_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/profile/client_profile_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/search/client_search_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int index = 0;

  final screens = [
    const ClientHomePage(),
    const ClientSearchPage(),
    const ClientAddPage(),
    const ClientFavoritePage(),
    const ClientProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      extendBody: true,
      body: screens[index],
      bottomNavigationBar: CurvedNavigationBar(
        index: index,
        onTap: (index) {
          this.index = index;
          // print(this.index);
          setState(() {});
        },
        backgroundColor: Colors.transparent,
        color: colors.primary,
        height: 60,
        items: [
          const Icon(
            Icons.home_rounded,
            color: Colors.white,
          ),
          const Icon(
            Icons.search_rounded,
            color: Colors.white,
          ),
          const Icon(
            Icons.add_rounded,
            color: Colors.white,
          ),
          const Icon(
            Icons.bookmark_rounded,
            color: Colors.white,
          ),
          const Icon(
            Icons.person_rounded,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
