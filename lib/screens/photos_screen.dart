import 'package:flutter/material.dart';
import '../network/api_service.dart';
import '../models/models.dart';

class PhotosScreen extends StatefulWidget {
  final Album? album;
  final User? user;

  const PhotosScreen({super.key, this.album, this.user})
      : assert(album != null || user != null);

  @override
  State<PhotosScreen> createState() => _PhotosScreenState();
}

class _PhotosScreenState extends State<PhotosScreen> {
  final ApiService _api = ApiService();
  late Future<List<Photo>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadPhotos();
  }

  Future<List<Photo>> _loadPhotos() async {
    if (widget.album != null) {
      return _api.getPhotosByAlbum(widget.album!.id);
    }
    final albums = await _api.getAlbumsByUser(widget.user!.id);
    final results = await Future.wait(
      albums.map((a) => _api.getPhotosByAlbum(a.id)),
    );
    return results.expand((p) => p).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photos')),
      body: FutureBuilder<List<Photo>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final photos = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final p = photos[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: Colors.black,
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          p.thumbnailUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stack) =>
                              const Icon(Icons.image, color: Colors.white),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          p.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ],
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
