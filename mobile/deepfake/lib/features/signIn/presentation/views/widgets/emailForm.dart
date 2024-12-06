import 'package:deepfake/features/signIn/presentation/views/widgets/custom_textFormField.dart';
import 'package:flutter/material.dart';

class Emailform extends StatelessWidget {
   Emailform({super.key});
  String? email;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormfield(
      onChanged: (value) {
        email = value;
      },
      input: "Email Address",
      prefixIcon: Icons.email,
    );
  }
}
