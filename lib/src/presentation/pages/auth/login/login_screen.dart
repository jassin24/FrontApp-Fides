import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginState.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/login_content.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginBloc, Loginstate>(
        listener: (context, state) {
          final response = state.response;
          if (state.isfirst == false) {
            Navigator.pushNamedAndRemoveUntil(context, "onboarding", (route) => false);
          } else if (response is Success) {
            final authresponse = response.data as AuthResponse;
            context.read<LoginBloc>().add(SaveUserSession(authResponse: authresponse));
            Navigator.pushNamedAndRemoveUntil(context, "client/menu", (route) => false);
          }
        },
        child: BlocBuilder<LoginBloc, Loginstate>(
          builder: (context, state) {
            final response = state.response;
            if (response is Loading) {
              return Stack(
                children: [
                  LoginContent(state),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              );
            }
            return LoginContent(state);
          },
        ),
      ),
    );
  }
}
