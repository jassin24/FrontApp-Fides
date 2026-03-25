import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/infrastructure/colores.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/bloc/postular_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Alternative_Text_FormField.dart';
import 'package:labolsitadetrabajo/src/presentation/widgets/Default_Button.dart';

class PostularContent extends StatelessWidget {
  final PostularState state;
  final Trabajo trabajo;
  const PostularContent(this.state, {super.key, required this.trabajo});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final postular = context.watch<PostularBloc>();
    final pago = state.pago;
    final descripcion = state.descripcion;
    double wi = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.center,
            child: Column(
              children: [
                SizedBox(
                  width: 120,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ClipOval(
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/img/user_image.png',
                        image: trabajo.imagen!,
                        fit: BoxFit.cover,
                        fadeInDuration: const Duration(seconds: 1),
                      ),
                    ),
                  ),
                ),
                Text(
                  "${trabajo.nombre!} requiere:",
                  style: TextStyle(
                    color: gristexto,
                    fontSize: 15,
                  ),
                ),
                Text(
                  trabajo.encabezado,
                  style: TextStyle(fontSize: 25, color: negro, fontWeight: FontWeight.bold),
                  maxLines: 3,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: colors.secondaryContainer,
                      ),
                      padding: const EdgeInsets.all(8),
                      width: (wi / 2) - 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Fecha Límite",
                            style: TextStyle(color: negro),
                          ),
                          Text(
                            "${trabajo.fecha_limite.day}-${trabajo.fecha_limite.month}-${trabajo.fecha_limite.year}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: colors.secondaryContainer,
                      ),
                      padding: const EdgeInsets.all(8),
                      width: (wi / 2) - 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Pago",
                            style: TextStyle(color: negro),
                          ),
                          Text(
                            "Bs ${trabajo.pago}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: colors.surfaceContainer,
              boxShadow: [
                const BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.19),
                  blurRadius: 20,
                  spreadRadius: 0,
                  offset: Offset(0, 10),
                ),
                const BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.23),
                  blurRadius: 6,
                  spreadRadius: 0,
                  offset: Offset(0, 6),
                )
              ],
            ),
            padding: const EdgeInsets.all(10),
            child: Form(
              key: state.formkey,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      "Ingresa tu postulación",
                      style: TextStyle(
                        fontFamily: 'OpenSans',
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    AlternativeTextFormfield(
                      label: "Descripcion",
                      hint: "Descripcion de Propuesta",
                      maxlength: 500,
                      maxlines: 4,
                      icon: Icons.description,
                      onChanged: postular.descripcionChanged,
                      errorMessage: descripcion.errorMessage,
                    ),
                    AlternativeTextFormfield(
                      label: "Pago",
                      hint: "Pago Esperado",
                      // initval: trabajo.pago.toString(),
                      icon: Icons.monetization_on,
                      maxlength: 7,
                      type: TextInputType.number,
                      formatos: [
                        FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d{0,2})')),
                      ],
                      onChanged: postular.pagoChanged,
                      errorMessage: pago.errorMessage,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 25.0),
                      width: double.infinity,
                      child: DefaultButton(
                        onPressed: () {
                          if (descripcion.value != "" && pago.value != "") {
                            context.read<PostularBloc>().add(FormSubmit(trabajo.id.toString()));
                          } else {
                            postular.descripcionChanged(descripcion.value);
                            postular.pagoChanged(pago.value);
                          }
                        },
                        text: "Enviar Propuesta",
                        margin: const EdgeInsetsGeometry.all(0),
                        color: colors.primary,
                        textcolor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
