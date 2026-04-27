// TODO Implement this library.// Isi dari lib/services/post_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cepu_app/models/post.dart'; // Pastikan path model ini benar

class PostService {
  static Future<void> addPost(Post post) async {
    // Sesuaikan 'posts' dengan nama koleksi di Firestore kamu
    CollectionReference posts = FirebaseFirestore.instance.collection('posts');
    
    // Asumsi class Post kamu punya method toMap() atau toJson()
    await posts.add({
      'image': post.image,
      'description': post.description,
      'category': post.category,
      'latitude': post.latitude,
      'longitude': post.longitude,
      'userId': post.userId,
      'fullName': post.fullName,
      'createdAt': FieldValue.serverTimestamp(), // Tambahan waktu upload
    });
  }
}