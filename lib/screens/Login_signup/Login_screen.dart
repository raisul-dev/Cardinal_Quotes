import 'package:cardinal_quotes/screens/Login_signup/signup_screen.dart';
import 'package:cardinal_quotes/screens/Login_signup/widgets/CustomTextField.dart';
import 'package:cardinal_quotes/screens/home_screen/home_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBECD5),
      body: Stack(
        children: [
          Positioned(
            top: 30,
            right:0,
            child: Image.asset("assets/images/Login/Bird.png", height: 150),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset("assets/images/Login/rose.png", fit: BoxFit.cover),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                //Login signup batton 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.brown),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        //user go to signup page 
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SignUpScreen()),
                          );
                        },
                        child: const Text("Sign Up"),
                      ),
                      const SizedBox(width: 30), 
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff52180D),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Log In",
                          style: TextStyle(color: Color(0xFFFBECD5)),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40), 

                 //user input text Fields,this text file provide our CostomTextFild
                  const CustomTextField(hint: "Enter your email address"),
                  const SizedBox(height: 20),
                  const CustomTextField(hint: "Enter Password", isPassword: true),

                  const SizedBox(height: 40), 
                   // next batton
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown.shade700,
                      minimumSize: const Size(160, 50), 
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    onPressed: () {
                   //go to home page 
                    Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const HomeScreen()),
                          );

                    },
                    child: const Text(
                      "Next",
                      style: TextStyle(color: Color(0xFFFBECD5)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
