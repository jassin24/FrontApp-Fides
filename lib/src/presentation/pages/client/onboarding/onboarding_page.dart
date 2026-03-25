import 'package:flutter/material.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/onboarding/onboarding_container.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController _controller = PageController();
  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                onLastPage = (index == 2);
              });
            },
            children: [
              OnboardingContainer(
                texto: "Bienvenido/a a una nueva forma de buscar Trabajo",
                color: verdeclaro,
                asset: "assets/animations/welcome.json",
                descripcion: "Descubre una nueva manera accesible y rápida en la palma de tu mano",
              ),
              OnboardingContainer(
                texto: "Crea Requerimientos y Selecciona a tu mejor opción",
                color: verdeclaro,
                asset: "assets/animations/select.json",
                descripcion: "Selecciona la oferta que mejor se ajuste a ti",
              ),
              OnboardingContainer(
                texto: "Encuentra los servicios o requerimientos en un mismo lugar",
                color: verdeclaro,
                asset: "assets/animations/app.json",
                descripcion: "",
              ),
            ],
          ),
          Container(
              alignment: const Alignment(0, 0.76),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                      onTap: () {
                        _controller.jumpToPage(2);
                      },
                      child: const Text("saltar")),
                  SmoothPageIndicator(controller: _controller, count: 3),
                  onLastPage
                      ? GestureDetector(
                          onTap: () {
                            Navigator.pushNamedAndRemoveUntil(context, "login", (route) => false);
                          },
                          child: const Text("Salir"))
                      : GestureDetector(
                          onTap: () {
                            _controller.nextPage(
                                duration: const Duration(milliseconds: 500), curve: Curves.easeIn);
                          },
                          child: const Text("Siguiente"))
                ],
              )),
        ],
      ),
    );
  }
}
