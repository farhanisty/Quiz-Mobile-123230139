import 'package:flutter/material.dart';
import 'package:kuis_139/pages/home_page.dart';
import 'package:kuis_139/pages/login_page.dart';
import 'package:kuis_139/pages/post_detail_page.dart';
import 'package:kuis_139/model/post.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(username: "139")
    );
  }
}
