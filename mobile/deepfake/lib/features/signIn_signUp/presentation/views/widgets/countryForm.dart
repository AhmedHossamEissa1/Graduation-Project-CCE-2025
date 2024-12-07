import 'package:flutter/material.dart';

class Countryform extends StatefulWidget {
  Countryform({super.key});

  @override
  State<Countryform> createState() => _CountryformState();
}

class _CountryformState extends State<Countryform> {
  String? selectedCountry;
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
        labelText: "Country of Residence",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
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
