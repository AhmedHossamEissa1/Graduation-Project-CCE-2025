import 'package:deepfake/features/signIn/presentation/views/widgets/custom_textFormField.dart';
import 'package:flutter/material.dart';

class Passwordform extends StatelessWidget {
  String? password;
   Passwordform({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTextFormfield(
                      obSecureText: true,
                      onChanged: (value) {
                        password = value;
                      },
                      input: "Password",
                      prefixIcon: Icons.lock,
                      suffixIcon: Icons.remove_red_eye,
                    );
  }
}