import 'package:deepfake/core/utils/constants.dart';
import 'package:flutter/material.dart';

class Customtextfieldnames extends StatelessWidget {
  final TextEditingController controller;
  String? firstName;
  final String txt;
  Customtextfieldnames(
      {super.key, required this.controller, required this.txt});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: (value) {
        firstName = value;
      },
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: txt,
        hintText: txt,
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
