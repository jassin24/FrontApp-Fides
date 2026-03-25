import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginState.dart';
import 'package:labolsitadetrabajo/src/presentation/utilities/constant.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_TextField.dart';

class LoginContent extends StatelessWidget {
  final Loginstate state;
  const LoginContent(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final registerBloc = context.watch<LoginBloc>();
    final email = registerBloc.state.email;
    final clave = registerBloc.state.clave;
    return Form(
      child: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(255, 55, 195, 81),
                  Color.fromARGB(255, 44, 171, 65),
                  Color.fromARGB(255, 60, 153, 55),
                  Color.fromARGB(255, 39, 144, 35),
                ],
                stops: [0.1, 0.4, 0.7, 0.9],
              ),
            ),
          ),
          SizedBox(
            height: double.infinity,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 120),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text(
                    "Sign In",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'OpenSans',
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  DefaultTextfield(
                    text: "Email",
                    initialValue: email.value,
                    icon: Icons.email_rounded,
                    onChanged: registerBloc.emailChanged,
                    errorMessage: email.errorMessage,
                  ),
                  Container(
                    height: 25,
                  ),
                  DefaultTextfield(
                    text: "Password",
                    initialValue: clave.value,
                    icon: Icons.key,
                    obscure: true,
                    onChanged: registerBloc.passwordChanged,
                    errorMessage: clave.errorMessage,
                  ),
                  Container(
                    alignment: Alignment.center,
                    child: _buildForgotPasswordBtn(context),
                  ),
                  DefaultButton(
                    text: "Iniciar Sesion",
                    onPressed: () {
                      // if (state.formkey != null) {
                      // if (state.formkey!.currentState!.validate()) {
                      if (state.email.isValid && state.clave.isValid) {
                        context.read<LoginBloc>().add(FormSubmit());
                      } else {
                        registerBloc.emailChanged(email.value);
                        registerBloc.passwordChanged(clave.value);
                      }
                      // } else {
                      //   print("El formulario no es valido");
                      // }
                      // } else {
                      //   print("El formulario no es valido");
                      // }
                    },
                  ),
                  _separatorOr(),
                  _buildRegisterBtn(context)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _separatorOr() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 25,
          height: 1,
          color: Colors.white,
          margin: const EdgeInsets.only(right: 5),
        ),
        const Text(
          "O",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
          ),
        ),
        Container(
          width: 25,
          height: 1,
          color: Colors.white,
          margin: const EdgeInsets.only(left: 5),
        ),
      ],
    );
  }

  Widget _buildRegisterBtn(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25.0),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, 'register');
        },
        style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(15),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            )),
        child: const Text(
          'Registrate',
          style: TextStyle(
            color: Color.fromARGB(255, 89, 170, 82),
            letterSpacing: 1.5,
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            fontFamily: 'OpenSans',
          ),
        ),
      ),
    );
  }

  Widget _buildForgotPasswordBtn(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, 'resetpass');
        },
        child: Text(
          'Ha olvidado la contraseña?',
          style: kLabelStyle,
        ),
      ),
    );
  }
}
