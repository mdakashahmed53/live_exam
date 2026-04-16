import 'package:flutter/material.dart';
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
    return SafeArea(
      child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.cyan, Colors.cyanAccent],
          ),
        ),
        child: SingleChildScrollView(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 280,
                          child: Text(
                            'Sign Up',
                            style: GoogleFonts.sekuya(
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),

                        Container(
                          width: 300,
                          height: 60,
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
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          width: 300,
                          height: 60,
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
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),


                        SizedBox(height: 10),
                        Container(
                          width: 300,
                          height: 60,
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
                                  fontSize: 20,
                                ),
                                suffixIcon: IconButton(

                                  onPressed: () {
                                    setState(() {
                                      isShow =! isShow;
                                    });
                                  },
                                  icon: isShow ? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          width: 300,
                          height: 60,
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
                                  fontSize: 20,
                                ),
                                suffixIcon: IconButton(

                                  onPressed: () {
                                    setState(() {
                                      isShow =! isShow;
                                    });
                                  },
                                  icon: isShow ? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                                ),
                              ),
                            ),
                          ),
                        ),

                       SizedBox(
                         height: 10,
                       ),

                        SizedBox(
                          width: 300,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                            ),
                            onPressed: () {},
                            child: Text(
                              "Sign Up",
                              style: GoogleFonts.archivoBlack(fontSize: 20),
                            ),
                          ),
                        ),
                        Text(
                          'Or',
                          style: GoogleFonts.plusJakartaSans(fontSize: 15),
                        ),
                        SizedBox(
                          width: 300,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                            ),
                            onPressed: () {},
                            child: Text(
                              "Sign Up",
                              style: GoogleFonts.archivoBlack(fontSize: 20),
                            ),
                          ),
                        ),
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
