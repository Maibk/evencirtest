import 'package:evencirtest/utils/app_colors.dart';
import 'package:evencirtest/view/main_wrapper.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColors.black, fontFamily: "Mulish"),
      home: MainWrapper(),
    );
  }
}
