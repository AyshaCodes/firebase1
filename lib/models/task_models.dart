// import 'package:flutter/foundation.dart';

// class Task {
//   final String id;
//   final String title;
//   final bool done;
//   final String userId;
//   final DateTime? createdAt;
//   Task (
//     {required this.id,
//     {required this.done,
//     { this.createdAt,
//     {required this.title,
//     {required this.userId });
//     //firestore->task
//     factory Task.fromFirestore( String id,Map<String,dynamic>)

// }
class Task {
  final String id;
  final String title;
  final bool done;
  final String userId;
  final DateTime? createdAt;

  Task({
    required this.id,
    required this.title,
    required this.done,
    required this.userId,
    this.createdAt,
  });

  // Pour lire depuis Firestore
  factory Task.fromFirestore(String id, Map<String, dynamic> data) {
    return Task(
      id: id,
      title: data['title'] ?? '',
      done: data['done'] ?? false,
      userId: data['userId'] ?? '',
      createdAt: data['createdAt'] != null ? (data['createdAt'] as dynamic).toDate() : null,
    );
  }

  // NOUVEAU : Pour écrire vers Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'done': done,
      'userId': userId,
      'createdAt': createdAt, // Firestore convertit automatiquement les DateTime en Timestamp
    };
  }
}
