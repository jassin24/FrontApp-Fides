import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/user/email.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/bloc/reset_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';
import 'package:lottie/lottie.dart';

class ResetPage extends StatelessWidget {
  const ResetPage({super.key});

  @override
  Widget build(BuildContext context) {
    int cont = 0;
    return Scaffold(
      body: BlocListener<ResetBloc, ResetState>(
        listener: (context, state) {
          if (state.formStatus == FormStatus.valido) {
            if (cont == 0) {
              Navigator.pushNamedAndRemoveUntil(context, "insertcode", (route) => false);
              cont++;
            }
          }
        },
        child: BlocBuilder<ResetBloc, ResetState>(
          builder: (context, state) {
            final resetcuent = context.watch<ResetBloc>();
            final email = resetcuent.state.email;

            if (state.formStatus == FormStatus.posting) {
              return Stack(
                children: [
                  Contenido(resetcuent: resetcuent, email: email),
                  Container(
                    color: Colors.black45,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ],
              );
            }
            return Contenido(resetcuent: resetcuent, email: email);
          },
        ),
      ),
    );
  }
}

class Contenido extends StatelessWidget {
  const Contenido({
    super.key,
    required this.resetcuent,
    required this.email,
  });

  final ResetBloc resetcuent;
  final Email? email;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset("assets/animations/Contactus.json",
                fit: BoxFit.fill, width: 200, height: 200),
            const Text(
              "¿Olvidó su contraseña?",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 30,
              ),
            ),
            Text(
              "Para restablecer la contraseña ingrese su email por favor",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: gristexto),
            ),
            AlternativeTextFormfield(
              initval: email!.value,
              label: 'Email',
              hint: "Ingrese su email",
              icon: Icons.email_rounded,
              onChanged: resetcuent.emailChanged,
              errorMessage: email!.errorMessage,
            ),
            const SizedBox(
              height: 10,
            ),
            ElevatedButton(
              onPressed: () {
                if (resetcuent.state.email!.isValid) {
                  context.read<ResetBloc>().add(FormSubmit());
                } else {
                  resetcuent.emailChanged(email!.value);
                }
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: verdeprimario,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                ),
              ),
              child: const Text(
                "Restaurar Password",
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            )
          ],
        ),
      ),
    );
  }
}
