import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/search/bloc/client_search_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/search/client_search_content.dart';

class ClientSearchPage extends StatelessWidget {
  const ClientSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Container(
      margin: const EdgeInsets.all(10),
      child: BlocListener<ClientSearchBloc, ClientSearchState>(
        listener: (context, state) {
          final response = state.response;
          if (response is ErrorData) {
            Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
          } else if (response is Success) {
            final res = response.data as ResponseStatus;
            Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
          }
        },
        child: BlocBuilder<ClientSearchBloc, ClientSearchState>(
          builder: (context, state) {
            final response = state.response;
            if (response is Loading) {
              return Stack(
                children: [
                  ClientSearchContent(
                    state: state,
                  ),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              );
            }
            return ClientSearchContent(state: state);
          },
        ),
      ),
    ));
  }
}
