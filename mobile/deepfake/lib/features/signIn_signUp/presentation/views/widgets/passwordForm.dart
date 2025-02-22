import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/custom_textFormField.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class Passwordform extends StatelessWidget {
  String? password;
  Passwordform({super.key, required this.password, required this.controller});
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormfield(
      flag: true,
      controller: controller,
      obSecureText: true,
      onChanged: (value) {
        password = value;
      },
      input: S.of(context).password,
      prefixIcon: Icons.lock,
      suffixIcon: true,
    );
  }
}
