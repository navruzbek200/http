import 'package:flutter/material.dart';
import '../network/api_service.dart';
import '../models/models.dart';

class TodosScreen extends StatefulWidget {
  final User user;

  const TodosScreen({super.key, required this.user});

  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> {
  final ApiService _api = ApiService();
  late Future<List<Todo>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getTodosByUser(widget.user.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: FutureBuilder<List<Todo>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final todos = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final t = todos[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.blue.shade200),
                ),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Text('E', style: TextStyle(color: Colors.white)),
                  ),
                  title: Text(t.title),
                  trailing: Icon(
                    t.completed ? Icons.check_box : Icons.check_box_outline_blank,
                    color: t.completed ? Colors.green : Colors.grey,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
