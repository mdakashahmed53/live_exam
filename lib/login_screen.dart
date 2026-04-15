import 'package:flutter/material.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      width: 280,
                      child: Text('LogIn', style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600
                      ),)),
                  SizedBox(
                    height: 10,
                  ),

                  Container(
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                      child: TextFormField(
                        decoration: InputDecoration(
                          // labelText: 'Email',
                          hintText: 'example@gmail.com',
                          prefixIcon: Icon(Icons.email, size: 25,),
                          hintStyle: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500
                          )
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    width: 300,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                      child: TextFormField(
                        decoration: InputDecoration(
                          // labelText: 'Email',
                            hintText: '*******',
                          prefixIcon: Icon(Icons.lock, size: 25,),
                          hintStyle: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700
                          ),
                          suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.visibility))
                        ),
                      ),
                    ),
                  ),
                  
                  ElevatedButton(onPressed: (){}, child: Text("LogIn"))

                ],
              ),
            )),
      ),
    );
  }
}
