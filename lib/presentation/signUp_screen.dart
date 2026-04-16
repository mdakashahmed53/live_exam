import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SingUpScreen extends StatefulWidget {
  const SingUpScreen({super.key});

  @override
  State<SingUpScreen> createState() => _SingUpScreenState();
}

class _SingUpScreenState extends State<SingUpScreen> {
  bool isShow = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.cyan, Colors.cyanAccent],
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(width: 5)),
                    gradient: LinearGradient(
                      colors: [Colors.cyan, Colors.cyanAccent],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Sign Up',
                          style: GoogleFonts.sekuya(
                            fontSize: 25.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 10.h),

                        // Email
                        Container(
                          width: 300.w,
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 4,
                            ),
                            child: TextFormField(
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                hintText: 'Name',
                                prefixIcon: Icon(Icons.email, size: 25),
                                hintStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 15.sp,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),

                        // Second Field (same as your code)
                        Container(
                          width: 300.w,
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 4,
                            ),
                            child: TextFormField(
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: 'example@gmail.com',
                                prefixIcon: Icon(Icons.email, size: 25),
                                hintStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 15.sp,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 8.h),

                        // Password
                        Container(
                          width: 300.w,
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 5,
                            ),
                            child: TextFormField(
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: isShow,
                              decoration: InputDecoration(
                                hintText: 'New Password',
                                prefixIcon: Icon(Icons.lock, size: 25),
                                hintStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 15.sp,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isShow = !isShow;
                                    });
                                  },
                                  icon: isShow
                                      ? Icon(Icons.visibility)
                                      : Icon(Icons.visibility_off),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 8.h),

                        // Confirm Password
                        Container(
                          width: 300.w,
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 5,
                            ),
                            child: TextFormField(
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: isShow,
                              decoration: InputDecoration(
                                hintText: 'Confirm Password',
                                prefixIcon: Icon(Icons.lock, size: 25),
                                hintStyle: GoogleFonts.plusJakartaSans(
                                  fontSize: 15.sp,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isShow = !isShow;
                                    });
                                  },
                                  icon: isShow
                                      ? Icon(Icons.visibility)
                                      : Icon(Icons.visibility_off),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 8.h),

                        // Sign Up Button
                        SizedBox(
                          width: 300.w,
                          height: 40.h,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                            ),
                            onPressed: () {},
                            child: Text(
                              "Sign Up",
                              style: GoogleFonts.archivoBlack(fontSize: 18.sp),
                            ),
                          ),
                        ),

                        // Text(
                        //   'Already have a Account?',
                        //   style: GoogleFonts.plusJakartaSans(fontSize: 15),
                        // ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/LogInScreen');
                          },
                          child: Text(
                            'Already have account?',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        // Second Button
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
