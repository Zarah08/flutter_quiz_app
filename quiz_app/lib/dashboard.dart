import 'package:flutter/material.dart';
import 'package:quiz_app/add_quiz.dart';

import 'profile.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // print('My quizes = $quiz');
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.gite_outlined, color: const Color.fromARGB(255, 230, 221, 253)),
        title: Text("Overview"),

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
            Image.asset("assets/home.png"),
            Card(
              child: ListTile(
                title: Text("Biology Test"),
                subtitle: Text("Cell, Botany, Zoology, Genetics, Bio-stats"),
                trailing: Icon(Icons.menu_book_outlined),
                iconColor: Colors.deepPurpleAccent,
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Maths Test"),
                subtitle: Text(
                  "AP and GP, Quadratic eqns, Geometry, Functions",
                ),
                trailing: Icon(Icons.shape_line),
                iconColor: Colors.deepPurpleAccent,
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Computer Science Test"),
                subtitle: Text(
                  "Computer architecture, Computer hardware, Analysis of algorithms, Problem solving",
                ),
                trailing: Icon(Icons.computer),
                iconColor: Colors.deepPurpleAccent,
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Statistics Test"),
                subtitle: Text(
                  "Mean, Median, Mode, Frequncy, Standard deviation, Probability",
                ),
                trailing: Icon(Icons.format_list_numbered),
                iconColor: Colors.deepPurpleAccent,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const AddQuiz(),
                ),
              );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
