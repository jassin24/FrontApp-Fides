import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_event.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_state.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_TextField.dart';

class RegisterContent extends StatelessWidget {
  final RegisterState state;
  const RegisterContent(this.state, {super.key});

  @override
  Widget build(BuildContext context) {
    final registerBloc = context.watch<RegisterBloc>();
    final email = registerBloc.state.email;
    final clave = registerBloc.state.clave;
    final nombres = registerBloc.state.nombres;
    final apellidos = registerBloc.state.apellidos;
    final celular = registerBloc.state.celular;
    final ci = registerBloc.state.ci;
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
          SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  "Regístrate",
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
                  text: "Nombres",
                  initialValue: nombres.value,
                  icon: Icons.label_important,
                  onChanged: registerBloc.nombresChanged,
                  errorMessage: nombres.errorMessage,
                ),
                const SizedBox(
                  height: 30,
                ),
                DefaultTextfield(
                  text: "Apellidos",
                  initialValue: apellidos.value,
                  icon: Icons.label_important_rounded,
                  onChanged: registerBloc.apellidosChanged,
                  errorMessage: apellidos.errorMessage,
                ),
                const SizedBox(
                  height: 30,
                ),
                DefaultTextfield(
                  text: "Ci",
                  initialValue: ci.value,
                  icon: CupertinoIcons.doc_person_fill,
                  onChanged: registerBloc.ciChanged,
                  errorMessage: ci.errorMessage,
                ),
                const SizedBox(
                  height: 30,
                ),
                DefaultTextfield(
                  text: "Celular",
                  icon: Icons.phone,
                  initialValue: celular.value,
                  onChanged: registerBloc.celularChanged,
                  errorMessage: celular.errorMessage,
                ),
                const SizedBox(
                  height: 30,
                ),
                DefaultTextfield(
                  text: "Email",
                  icon: Icons.email_rounded,
                  initialValue: email.value,
                  onChanged: registerBloc.emailChanged,
                  errorMessage: email.errorMessage,
                ),
                Container(
                  height: 25,
                ),
                DefaultTextfield(
                  text: "Password",
                  icon: Icons.key,
                  initialValue: clave.value,
                  obscure: true,
                  onChanged: registerBloc.claveChanged,
                  errorMessage: clave.errorMessage,
                ),
                //Boton de registro
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 25.0),
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (state.nombres.isValid &&
                          state.apellidos.isValid &&
                          state.celular.isValid &&
                          state.ci.isValid &&
                          state.clave.isValid &&
                          state.email.isValid) {
                        context.read<RegisterBloc>().add(FormSubmit());
                      } else {
                        registerBloc.emailChanged(email.value);
                        registerBloc.claveChanged(clave.value);
                        registerBloc.nombresChanged(nombres.value);
                        registerBloc.apellidosChanged(apellidos.value);
                        registerBloc.ciChanged(ci.value);
                        registerBloc.celularChanged(celular.value);
                      }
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
                ),
                _separatorOr(),
                _buildLoginBtn(context),
              ],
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

  Widget _buildLoginBtn(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25.0),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(10),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            )),
        child: const Text(
          'Inicia Sesión',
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
}
