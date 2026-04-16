import 'package:flutter/material.dart';
import 'package:live_exam/presentation/signUp_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      // routes: {
      //
      //   '/':(context)=>LogInScreen(),
      //
      // },
      //
      // initialRoute: '/',
      title: 'Live Test Exam',
      home: SingUpScreen(),

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15)
            ),
            backgroundColor: Colors.grey,
            foregroundColor: Colors.white,
          ),
        ),
        inputDecorationTheme: InputDecorationThemeData(
          border: InputBorder.none
        ),
        
        
      ),
    );
  }
}
