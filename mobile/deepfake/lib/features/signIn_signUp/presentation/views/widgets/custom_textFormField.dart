import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';

class CustomTextFormfield extends StatefulWidget {
  final String? input; // Use 'final' for immutable fields
  Function(String)? onChanged;
  String? id;
  bool? flag; // Flag to toggle between email and password validation
  bool? obSecureText;
  final IconData prefixIcon;
  final bool suffixIcon;
  final TextEditingController controller;
  CustomTextFormfield(
      {super.key,
      this.input,
      this.onChanged,
      this.id,
      this.obSecureText = false,
      required this.prefixIcon,
      this.suffixIcon = false,
      required this.controller,
      this.flag = false});

  @override
  State<CustomTextFormfield> createState() => _CustomTextFormfieldState();
}

class _CustomTextFormfieldState extends State<CustomTextFormfield> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      style: const TextStyle(color: Colors.black),
      obscureText: widget.obSecureText!, // Obscure text only for password
      onChanged: (value) {
        if (widget.onChanged != null) widget.onChanged!(value);
      },
      validator: (value) {
        if (widget.flag! == true) {
          // Password validation
          return MultiValidator([
            RequiredValidator(errorText: 'Password is required'),
            MinLengthValidator(8,
                errorText: 'Password must be at least 8 characters long'),
            PatternValidator(r'(?=.*?[#?!@$%^&*-])',
                errorText: 'Password must have at least one special character'),
          ])(value);
        } else if (widget.flag! == false) {
          // Email validation
          return MultiValidator([
            RequiredValidator(errorText: 'Email is required'),
            EmailValidator(errorText: 'Enter a valid email address'),
          ])(value);
        }
      },
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              // Toggle between password and email validation
              if (widget.flag!) {
                widget.obSecureText =
                    !(widget.obSecureText)!; // Obscure text for password
              }
            });
          },
          child: widget.suffixIcon
              ? widget.obSecureText! // If flag is true, show password toggle
                  ? const Icon(Icons.visibility_off)
                  : const Icon(
                      Icons.visibility,
                      color: Color(0xffA8A8A8),
                    )
              : const SizedBox.shrink(),
        ),
        prefixIcon: Icon(
          widget.prefixIcon,
          color: const Color(0xffA8A8A8),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: widget.input,
        hintText: widget.input,
        hintStyle: const TextStyle(color: Color(0xffA8A8A8)),
        labelStyle: const TextStyle(color: kedgesRegestration),
        enabledBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: kedgesRegestration),
        ),
        focusedBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: kedgesRegestration),
        ),
      ),
    );
  }
}
