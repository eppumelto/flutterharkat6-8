import 'package:flutter/material.dart';
import 'database.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Person> people = [];

  Future<void> loadPeople() async {
    final data = await DatabaseHelper.instance.getPeople();
    setState(() {
      people = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter SQLite Demo")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: loadPeople,
            child: const Text("Lataa tiedot"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: people.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(people[index].name),
                  subtitle: Text("ID: ${people[index].id}"),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
