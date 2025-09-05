import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Page"),
        // backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 24),
            CircleAvatar(backgroundImage: AssetImage("assets/profile.png")),

            SizedBox(height: 24),

            Text("Name: Zarah Abubakar Kari"),
            SizedBox(height: 24),
            Text("Email: zarahabubakar1234@gmail.com"),
            SizedBox(height: 24),
            Text("Username: Azzah"),
            SizedBox(height: 24),
            Text("Phone Number: 08099999999"),
            SizedBox(height: 24),
            ElevatedButton(onPressed: () {}, child: Text("Logout")),
          ],
        ),
      ),
    );
  }
}
