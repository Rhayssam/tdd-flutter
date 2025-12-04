import 'package:flutter/material.dart';
import 'package:testes_unitarios_tdd/app/pages/register_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const RegisterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
