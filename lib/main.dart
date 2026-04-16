import 'package:flutter/material.dart';
import 'package:live_exam/presentation/login_screen.dart';
import 'package:live_exam/presentation/signUp_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MaterialApp(
          routes: {
            '/LogInScreen': (context) => LogInScreen(),
            '/SingUpScreen': (context) => SingUpScreen(),
          },

          initialRoute: '/LogInScreen',

          title: 'Live Test Exam',

          // home: SingUpScreen(),
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Colors.grey,
                foregroundColor: Colors.white,
              ),
            ),
            inputDecorationTheme: InputDecorationThemeData(
              border: InputBorder.none,
            ),
          ),
        );
      },
    );
  }
}
