import 'package:daily_spark/cubits/cubit/category_cubit.dart';
import 'package:daily_spark/database/categorieshelper.dart';
import 'package:daily_spark/database/mealsDetailsHelper.dart';
import 'package:daily_spark/database/mealshelper.dart';
import 'package:daily_spark/database/randomHelper.dart';
import 'package:daily_spark/screens/mainscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  await ApiHelper.initDio();
  await MealsHelper.initDio();
  await MealsDetailsHelper.initDio();
  await RandomHelper.initDio();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

