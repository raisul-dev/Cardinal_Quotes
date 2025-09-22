import 'package:cardinal_quotes/screens/Login_signup/Login_screen.dart';
import 'package:cardinal_quotes/screens/Login_signup/widgets/CustomTextField.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBECD5),
      body: Stack(
        children: [
          Positioned(
            top: 30,
            right: 0,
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
                  // top batton
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff52180D),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(color: Color(0xFFFBECD5)),
                        ),
                      ),
                      const SizedBox(width: 30), 
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.brown),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 14),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        },
                        child: const Text("Log In"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  //user input text Fields,this text file provide our CostomTextFild
                  const CustomTextField(hint: "Username"),
                  const SizedBox(height: 10),
                  const CustomTextField(hint: "Phone Number"),
                  const SizedBox(height: 10),
                  const CustomTextField(hint: "Password", isPassword: true),
                  const SizedBox(height: 10),
                  const CustomTextField(hint: "Email"),

                  const SizedBox(height: 30), 
                 // this is next batton 
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown.shade700,
                      minimumSize: const Size(160, 50),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    onPressed: () {
                      // go to login screen and login to home page 
                     
                     Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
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
