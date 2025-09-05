import 'package:flutter/material.dart';
import 'dashboard.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.gite_outlined, color: Colors.deepPurpleAccent),
        title: Text("IDGA Quiz App"),
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          children: [
            Text(
              "Create an Account",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("Enter your Personal Data and Create Account"),
            SizedBox(height: 10),
            Image.asset("assets/signup.png", width: 300,),
            TextFormField(
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your first name',
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your last name',
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your email address',
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your password',
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const Dashboard(),
                  ),
                );
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(child: Text("Already have an account? Log in now",textAlign: TextAlign.center,),),
    );
  }
}
