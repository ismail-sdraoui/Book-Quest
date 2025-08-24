import 'package:flutter/material.dart';
import 'Pages/main_page.dart';
import 'package:provider/provider.dart';
import 'Themes/theme_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Book Quest',
        theme: Provider.of<ThemeProvider>(context).themeData,
        home: MainPage());
  }
}
