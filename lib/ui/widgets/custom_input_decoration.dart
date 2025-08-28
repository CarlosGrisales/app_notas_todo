import 'package:app_notas_todo/util/customs.dart';
import 'package:flutter/material.dart';

class CustomTextInput extends StatelessWidget {
  /// Crea una instancia de [CustomTextInput].
  ///
  /// - [controller] es obligatorio y se utiliza para manejar el texto ingresado.
  /// - [hintText] es un texto sugerido que aparece cuando el campo está vacío.
  /// - [maxLines] define la cantidad de líneas permitidas (por defecto es 1).
  const CustomTextInput({
    super.key,
    required this.controller,
    this.hintText = '',
    this.maxLines = 1,
  });

  /// Controlador del campo de texto.
  ///
  /// Se utiliza para obtener o modificar el contenido del campo.
  final TextEditingController controller;

  /// Texto sugerido que se muestra cuando el campo está vacío.
  final String hintText;

  /// Número máximo de líneas del campo de texto.
  ///
  /// Si se desea una entrada multilínea, este valor puede aumentarse.
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: CustomTextStyles.medium.copyWith(
        color: CustomColors.primary200,
        fontWeight: FontWeight.w400,
      ),
      controller: controller,
      maxLines: maxLines,
      cursorColor: CustomColors.primary200,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: CustomColors.primary200),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: CustomColors.primary200),
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: CustomColors.text100),
          borderRadius: BorderRadius.circular(20),
        ),
        focusColor: CustomColors.primary200,
        fillColor: CustomColors.primary200,
      ),
    );
  }
}
