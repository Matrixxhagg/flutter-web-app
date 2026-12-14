import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Web',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.green,
      ),
      home: const StudentList(),
    );
  }
}

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  final List<Map<String, dynamic>> students = [
    {'name': 'Иван', 'age': 20},
    {'name': 'Мария', 'age': 22},
    {'name': 'Пётр', 'age': 21},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список студентов'),
        backgroundColor: Colors.green[900],
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) => Card(
          color: Colors.grey[900],
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(
              students[index]['name'],
              style: const TextStyle(color: Colors.greenAccent),
            ),
            trailing: Text(
              '${students[index]['age']} лет',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          setState(() {
            students.add({'name': 'Новый', 'age': 18});
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
