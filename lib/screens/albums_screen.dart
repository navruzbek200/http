import 'package:flutter/material.dart';
import '../network/api_service.dart';
import '../models/models.dart';
import 'photos_screen.dart';

class AlbumsScreen extends StatefulWidget {
  final User user;

  const AlbumsScreen({super.key, required this.user});

  @override
  State<AlbumsScreen> createState() => _AlbumsScreenState();
}

class _AlbumsScreenState extends State<AlbumsScreen> {
  final ApiService _api = ApiService();
  late Future<List<Album>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getAlbumsByUser(widget.user.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Albums')),
      body: FutureBuilder<List<Album>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final albums = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: albums.length,
            itemBuilder: (context, index) {
              final a = albums[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.blue.shade200),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Text('${a.id}', style: const TextStyle(color: Colors.white)),
                  ),
                  title: Text(a.title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PhotosScreen(album: a)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
