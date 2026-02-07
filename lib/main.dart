import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:to_do/shared/bloc_observer.dart';

import 'layout/home_layout_screen.dart';
import 'module/test_widget/test_widget.dart';


void main() {
  Bloc.observer = MyBlocObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          shape: CircleBorder(),
          backgroundColor: Colors.blue,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.grey[300],
        ),
      ),
      home: HomeLayoutScreen(),
    );
  }
}

