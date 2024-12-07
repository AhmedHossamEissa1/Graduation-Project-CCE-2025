import 'package:flutter/material.dart';

class Countryform extends StatefulWidget {
  Countryform({super.key});

  @override
  State<Countryform> createState() => _CountryformState();
}

class _CountryformState extends State<Countryform> {
  String? selectedCountry = "Egypt";
  // Holds the selected country
  final List<String> countries = [
    "Egypt",
    "United States",
    "Canada",
    "India",
    "Germany",
    "France",
    "Australia",
  ];
  // List of countries
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedCountry, // The currently selected value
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
