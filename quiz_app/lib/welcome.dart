import 'package:flutter/material.dart';
import 'package:quiz_app/login.dart';
import 'signUp.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("IDGA Quiz App")),
      body: Column(
        children: [
          Image.asset("assets/welcome.png"),
          Text(
            "Empower Yourself With A Quick Knowledge Test",
            textAlign: TextAlign.center,

            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            margin: EdgeInsets.all(15),
            child: Text(
              "Use the IDGA Quiz App to test your knowlege so far, here is a quick recap into this weeks training then go ahead and take the quiz",
            ),
          ),
          Text("BEST OF LUCK!!"),
          ElevatedButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => const SignUp()),
              ),
            },
            child: Text("Sign up"),
            style: ElevatedButton.styleFrom(
              // backgroundColor: Colors.blue,
            ),
          ),
          ElevatedButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => const LogIn()),
              ),
            },
            child: Text("Login"),
          ),
        ],
      ),
    );
  }
}
