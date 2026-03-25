import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/main.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/bloc/reset_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';
import 'package:lottie/lottie.dart';

class ChangeClavePage extends StatelessWidget {
  const ChangeClavePage({super.key});

  @override
  Widget build(BuildContext context) {
    int cont = 0;
    return Scaffold(
      body: BlocListener<ResetBloc, ResetState>(
        listener: (context, state) {
          if (state.formStatus == FormStatus.valido) {
            if (cont == 0) {
              Navigator.pushAndRemoveUntil(context,
                  MaterialPageRoute(builder: (context) => const MyApp()), (route) => false);
              cont++;
            }
          }
        },
        child: BlocBuilder<ResetBloc, ResetState>(
          builder: (context, state) {
            if (state.formStatus == FormStatus.posting) {
              return Stack(
                children: [
                  const Contenido(),
                  Container(
                    color: Colors.black45,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ],
              );
            }
            return const Contenido();
          },
        ),
      ),
    );
  }
}

class Contenido extends StatelessWidget {
  const Contenido({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: BlocBuilder<ResetBloc, ResetState>(
          builder: (context, state) {
            final resetcuent = context.watch<ResetBloc>();
            final password = resetcuent.state.password;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset("assets/animations/resetpass.json",
                    fit: BoxFit.fill, width: 200, height: 200),
                const Text(
                  "Actualiza tu Contraseña",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 30,
                  ),
                ),
                AlternativeTextFormfield(
                  label: 'Contraseña',
                  hint: "Ingrese su nueva contraseña",
                  obscure: true,
                  icon: Icons.email_rounded,
                  onChanged: resetcuent.passChanged,
                  errorMessage: password!.errorMessage,
                ),
                const SizedBox(
                  height: 10,
                ),
                ElevatedButton(
                  onPressed: () {
                    if (state.password!.isValid) {
                      context.read<ResetBloc>().add(ChangeSubmit());
                    } else {
                      resetcuent.passChanged(password.value);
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
                    "Actualizar Contraseña",
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
