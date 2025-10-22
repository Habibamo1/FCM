import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/data/models/todo.dart';
import 'package:final_project/data/services/firestore_service.dart';
import 'package:final_project/screens/edit_todo_screen.dart';
import 'package:flutter/material.dart';

class TodoListScreen extends StatelessWidget {
  final FirestoreService _fs = FirestoreService();

  TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print('Building TodoListScreen');
    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('todos').snapshots(),
        builder: (context, snapshot) {
          print('StreamBuilder state: ${snapshot.connectionState}');
          if (snapshot.hasError) {
            print('StreamBuilder error: ${snapshot.error}');
            return Text('Error: ${snapshot.error}');
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            print('StreamBuilder waiting...');
            return CircularProgressIndicator();
          }

          final todos = snapshot.data!.docs;
          print('Received ${todos.length} todos');

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index].data() as Map<String, dynamic>;
              print('Todo ${index}: ${todo['title']}');
              return ListTile(title: Text(todo['title']));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EditTodoScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
