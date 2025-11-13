import 'package:flutter/material.dart';
import '../atoms/atom_text_form_field.dart';

/// Molécula: etiqueta + campo de formulario
class LabeledInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;

  const LabeledInput({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.validator,
    this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
  Text(label, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        AtomTextFormField(
          controller: controller,
          hintText: hintText,
          validator: validator,
          onSaved: onSaved,
        ),
      ],
    );
  }
}
