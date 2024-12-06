import 'package:flutter/material.dart';

class CustomTextFormfield extends StatefulWidget {
  final String? input; // Use 'final' for immutable fields
  Function(String)? onChanged;
  String? id;
  bool? obSecureText;
  final IconData prefixIcon;
  final bool suffixIcon;
final TextEditingController controller;
  CustomTextFormfield({
    Key? key,
    this.input,
    this.onChanged,
    this.id,
    this.obSecureText = false,
    required this.prefixIcon,
    this.suffixIcon = false, required this.controller,
  }) : super(key: key);

  @override
  State<CustomTextFormfield> createState() => _CustomTextFormfieldState();
}

class _CustomTextFormfieldState extends State<CustomTextFormfield> {
  bool flag = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
controller: widget.controller,
      style: TextStyle(color: Colors.black),
      obscureText: widget.obSecureText!,
      onChanged: (value) {
        widget.onChanged!(value);
      },
      validator: (value) {
        if (value == '') {
          return 'Required field';
        }
      },
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              flag = !flag;
              widget.obSecureText = !(widget.obSecureText!);
            });
          },
          child: widget.suffixIcon
              ? flag
                  ? Icon(Icons.visibility_off)
                  : Icon(
                      Icons.visibility,
                      color: Color(0xffA8A8A8),
                    )
              : SizedBox.shrink(),
        ),
        prefixIcon: Icon(
          widget.prefixIcon,
          color: Color(0xffA8A8A8),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: widget.input,
        hintText: widget.input,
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
