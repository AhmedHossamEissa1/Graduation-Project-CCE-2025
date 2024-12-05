import 'package:flutter/material.dart';

class CustomTextFormfield extends StatelessWidget {
  final String? input; // Use 'final' for immutable fields
  Function(String)? onChanged;
  String? id;
  bool? obSecureText;
  final IconData prefixIcon;
  IconData? suffixIcon;

  // Constructor with both input and onChanged parameters
  CustomTextFormfield({
    Key? key,
    this.input,
    this.onChanged,
    this.id,
    this.obSecureText = false,
    required this.prefixIcon,
    this.suffixIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      style: TextStyle(color: Colors.amber),
      obscureText: obSecureText!,
      onChanged: (value) {
        onChanged!(value);
      },
      validator: (value) {
        if (value == '') {
          return 'Required field';
        }
      },
      decoration: InputDecoration(
        suffixIcon: Icon(
          suffixIcon,
          color: Color(0xffA8A8A8),
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: Color(0xffA8A8A8),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: input,
        hintText: "Enter Your Email",
        hintStyle: TextStyle(color: Color(0xffA8A8A8)),
        labelStyle: const TextStyle(color: Color(0xff0F1D45)),
        enabledBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
        focusedBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
      ),
    );
  }
}
