import 'package:flutter/material.dart';

// Define your light mode theme data
ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    background: Color.fromARGB(255, 223, 223, 223), // White background
    primary: Color.fromARGB(255, 236, 236, 236), // Black primary color
    secondary: Colors.grey.shade300, // Light grey secondary color
    tertiary: Colors.grey[600],
    inversePrimary: Color.fromARGB(255, 23, 24, 28),
    onTertiary: Colors.grey[300],
  ),
);
