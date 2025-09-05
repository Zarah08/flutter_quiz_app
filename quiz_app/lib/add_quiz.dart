import 'package:flutter/material.dart';
import 'package:quiz_app/profile.dart';

class AddQuiz extends StatefulWidget {
  const AddQuiz({super.key});

  @override
  State<AddQuiz> createState() => _AddQuizState();
}

class _AddQuizState extends State<AddQuiz> {
  String title = '';
  String description = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text("Add Quiz"),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.deepPurpleAccent),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
            icon: Icon(Icons.account_circle, color: Colors.deepPurpleAccent),
          ),
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(15),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter a quiz title',
              ),
              onChanged: (value) {
                title = value;
              },
            ),
            SizedBox(height: 20,),
            TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter a quiz description',
              ),
              onChanged: (value) {
                description = value;
              },
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              
            }, child: Text("Add")),
          ],
        ),
      ),
    );
  }
}
