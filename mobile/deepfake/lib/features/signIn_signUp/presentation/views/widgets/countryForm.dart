import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/countryListConstants.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

class Countryform extends StatefulWidget {
  final TextEditingController controller; // Controller to hold selected country

  const Countryform({super.key, required this.controller});

  @override
  State<Countryform> createState() => _CountryformState();
}

class _CountryformState extends State<Countryform> {
  String? selectedCountry = "Egypt";

  @override
  void initState() {
    super.initState();
    widget.controller.text = selectedCountry!; // Initialize controller
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedCountry,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        enabledBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
        focusedBorder: const OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
        labelText: S.of(context).country,
      ),
      items: countries.map((country) {
        return DropdownMenuItem<String>(
          value: country,
          child: Text(country),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedCountry = value;
          widget.controller.text = value!; // Update controller value
        });
      },
    );
  }
}
