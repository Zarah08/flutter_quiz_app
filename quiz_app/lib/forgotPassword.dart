import 'package:flutter/material.dart';
import 'login.dart';

class Forgotpassword extends StatelessWidget{
  const Forgotpassword({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Reset Password")),
        body: Center(
          child: Container(margin: EdgeInsets.all(15),
            child: Column(
              children: [
                Text("Welcome to Personal Tracker App Password Reset"),
                SizedBox(height: 10,),
                Text("Reset Password"),
                SizedBox(height: 10,),
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your email',
                  ),
                ),
                SizedBox(height: 24),
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your new password',
                  ),
                ),
                SizedBox(height: 24),
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'confirm new password',
                  ),
                ),
                SizedBox(height: 24),
                
                SizedBox(height: 24),
            
                
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const LogIn(),
                  ),
                );
                  },
                  child: Text("Verify"),
                ),
                
              ],
            ),
            
          ),
          
        ),
        
      ),
    );
  }
}