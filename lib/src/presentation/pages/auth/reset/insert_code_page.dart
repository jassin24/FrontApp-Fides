import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/bloc/reset_bloc.dart';
import 'package:lottie/lottie.dart';

class InsertCodePage extends StatelessWidget {
  const InsertCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    int cont = 0;
    return Scaffold(
      body: BlocListener<ResetBloc, ResetState>(
        listener: (context, state) {
          if (state.formStatus == FormStatus.valido) {
            if (cont == 0) {
              Navigator.pushNamedAndRemoveUntil(context, "changepass", (route) => false);
              cont++;
            }
          }
        },
        child: BlocBuilder<ResetBloc, ResetState>(
          builder: (context, state) {
            if (state.formStatus == FormStatus.posting) {
              return Stack(
                children: [
                  const Cuerpo(),
                  Container(
                    color: Colors.black45,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ],
              );
            }
            return const Cuerpo();
          },
        ),
      ),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset("assets/animations/codeotp.json", fit: BoxFit.fill, width: 200, height: 200),
          const Text(
            "Verificación de Código",
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 25,
            ),
          ),
          const Text(
            "Ingrese el código que se ha enviado a su correo electrónico",
            textAlign: TextAlign.center,
          ),
          OtpTextField(
            numberOfFields: 6,
            textStyle: const TextStyle(fontWeight: FontWeight.w900),
            cursorColor: verdeprimario,
            focusedBorderColor: verdeprimario,
            onSubmit: (String verificationCode) {
              context.read<ResetBloc>().add(FormOTPSubmit(verificationCode));
            },
          ),
        ],
      ),
    );
  }
}
