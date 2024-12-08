import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/countryListConstants.dart';
import 'package:flutter/material.dart';

class Countryform extends StatefulWidget {
  const Countryform({super.key});

  @override
  State<Countryform> createState() => _CountryformState();
}

class _CountryformState extends State<Countryform> {
  String? selectedCountry = "Egypt";
  // Holds the selected country

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedCountry, // The currently selected value
      decoration:const InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        enabledBorder:  OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
        focusedBorder:  OutlineInputBorder(
          gapPadding: 10,
          borderSide: BorderSide(color: Color(0xff0F1D45)),
        ),
        labelText: "Country of Residence",
      ),
      items: countries.map((country) {
        return DropdownMenuItem<String>(
          value: country,
          child: Text(country),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedCountry = value; // Update the selected country
        });
      },
    );
  }
}
