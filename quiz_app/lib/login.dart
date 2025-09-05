import 'package:flutter/material.dart';
import 'package:quiz_app/forgotPassword.dart';
import 'dashboard.dart';

class LogIn extends StatelessWidget {
  const LogIn({super.key});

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
              "Welcome Back!",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("Enter your Log In Information"),
            SizedBox(height: 30),
            Image.asset("assets/signin.png"),
            TextFormField(
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your username',
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Enter your password',
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const Forgotpassword(),
                  ),
                );
                }, child: Text("Forgot Password?")),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const Dashboard(),
                  ),
                );
              },
              child: Text("Log In"),
            ),
            
          ],
        ),
        
      ),
    bottomNavigationBar: BottomAppBar(child: Text("Don't have an account? Sign up now",textAlign: TextAlign.center,),),
    );
  }
}
