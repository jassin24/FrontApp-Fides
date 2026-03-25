import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/Register_content.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_event.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<RegisterBloc, RegisterState>(
        listener: (context, state) {
          final response = state.response;
          if (response is Success) {
            final authResponse = response.data as AuthResponse;
            // context.read<RegisterBloc>().add(FormReset());
            context.read<RegisterBloc>().add(SaveUserSession(authResponse: authResponse));
            Navigator.pushNamedAndRemoveUntil(context, "client/home", (route) => false);
          }
        },
        child: BlocBuilder<RegisterBloc, RegisterState>(
          builder: (context, state) {
            final response = state.response;
            if (response is Loading) {
              return Stack(
                children: [
                  RegisterContent(state),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              );
            }
            return RegisterContent(state);
          },
        ),
      ),
    );
  }
}
