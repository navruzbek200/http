import 'package:flutter/material.dart';
import '../models/models.dart';
import 'posts_screen.dart';
import 'albums_screen.dart';
import 'todos_screen.dart';
import 'photos_screen.dart';

class UserActionsScreen extends StatelessWidget {
  final User user;

  const UserActionsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User actions')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _ActionButton(
              label: 'Posts',
              color: Colors.pink,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PostsScreen(user: user)),
              ),
            ),
            _ActionButton(
              label: 'Albums',
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AlbumsScreen(user: user)),
              ),
            ),
            _ActionButton(
              label: 'Todos',
              color: Colors.deepPurple.shade300,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TodosScreen(user: user)),
              ),
            ),
            _ActionButton(
              label: 'Photos',
              color: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PhotosScreen(user: user)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
