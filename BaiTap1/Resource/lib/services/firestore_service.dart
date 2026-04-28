import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:baitap1/models/task.dart';
import 'package:baitap1/utils/constants.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Create a new task
  Future<void> addTask(String title) async {
    try {
      await _db.collection(AppConstants.tasksCollection).add({
        'title': title,
        'isDone': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Error adding task: $e');
    }
  }

  // Get all tasks as a stream for real-time updates
  Stream<List<Task>> getTasksStream() {
    return _db
        .collection(AppConstants.tasksCollection)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => Task.fromFirestore(doc)).toList();
        });
  }

  // Update task completion status
  Future<void> updateTaskStatus(String taskId, bool isDone) async {
    try {
      await _db.collection(AppConstants.tasksCollection).doc(taskId).update({
        'isDone': isDone,
      });
    } catch (e) {
      throw Exception('Error updating task: $e');
    }
  }

  // Update task title
  Future<void> updateTaskTitle(String taskId, String title) async {
    try {
      await _db.collection(AppConstants.tasksCollection).doc(taskId).update({
        'title': title,
      });
    } catch (e) {
      throw Exception('Error updating task title: $e');
    }
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    try {
      await _db.collection(AppConstants.tasksCollection).doc(taskId).delete();
    } catch (e) {
      throw Exception('Error deleting task: $e');
    }
  }

  // Delete all tasks (optional)
  Future<void> deleteAllTasks() async {
    try {
      final snapshot = await _db.collection(AppConstants.tasksCollection).get();
      for (final doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      throw Exception('Error deleting all tasks: $e');
    }
  }
}
