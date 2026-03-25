import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/blocProviders.dart';
import 'package:labolsitadetrabajo/injection.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/login_screen.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/Register_Screen.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/change_clave_Page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/insert_code_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/reset_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/client_home_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/menu/menu_page.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/onboarding/onboarding_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MultiBlocProvider(
        providers: blocProvider,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          builder: FToastBuilder(),
          title: 'Flutter Demo',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xff2FB144),
              primary: const Color(0xff2FB144),
              background: const Color(0xfff6f6f6),
              secondary: const Color(0xffe4f6ee),
              onPrimary: const Color(0xff898a89),
              onSecondary: const Color(0xff404145),
            ),
          ),
          initialRoute: 'login',
          routes: {
            'login': (BuildContext context) => const LoginScreen(),
            'onboarding': (BuildContext context) => const OnboardingPage(),
            'register': (BuildContext context) => const RegisterScreen(),
            'resetpass': (BuildContext context) => const ResetPage(),
            'insertcode': (BuildContext context) => const InsertCodePage(),
            'changepass': (BuildContext context) => const ChangeClavePage(),
            'client/home': (BuildContext context) => const ClientHomePage(),
            'client/menu': (BuildContext context) => const MenuPage(),
          },
        ),
      ),
    );
  }
}
