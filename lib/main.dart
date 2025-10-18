import 'package:flutter/material.dart';
import 'screen/login_page.dart';
import 'screen/page_list_pegawai.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pegawai',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
      routes: {
        '/listPegawai': (context) => const PageListPegawai(),
      },
    );
  }
}