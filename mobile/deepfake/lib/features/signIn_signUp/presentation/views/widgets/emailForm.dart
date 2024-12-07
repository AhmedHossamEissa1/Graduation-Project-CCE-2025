import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/custom_textFormField.dart';
import 'package:flutter/material.dart';

class Emailform extends StatelessWidget {
   Emailform({super.key, required String email, required this.controller});
  String? email;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormfield(
      controller: controller,
      onChanged: (value) {
        email = value;
      },
      input: "Email Address",
      prefixIcon: Icons.email,
    );
  }
}
