import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  static const Duration _requestTimeout = Duration(seconds: 1);

  // Helper to get the current user's tasks collection reference
  CollectionReference<Map<String, dynamic>> _getTasksCollection() {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User must be logged in to access tasks.');
    }
    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('tasks');
  }

  // Fetch tasks as a real-time stream
  Stream<List<Task>> getTasksStream() {
    try {
      final collection = _getTasksCollection();
      return collection
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          return Task.fromMap(doc.data(), doc.id);
        }).toList();
      });
    } catch (e) {
      debugPrint('Error getting tasks stream: $e');
      // Yield an empty list instead of Stream.value to avoid dead streams
      return Stream.value([]);
    }
  }

  // Add a new task
  Future<void> addTask(Task task) async {
    try {
      final collection = _getTasksCollection();
      await collection.add(task.toMap()).timeout(_requestTimeout);
    } on TimeoutException {
      debugPrint('Task add queued offline');
    } catch (e) {
      debugPrint('Error adding task: $e');
      throw Exception('Failed to add task: $e');
    }
  }

  // Update an existing task
  Future<void> updateTask(Task task) async {
    try {
      if (task.id.isEmpty) {
        throw Exception('Task ID cannot be empty when updating.');
      }
      final collection = _getTasksCollection();
      await collection.doc(task.id).update(task.toMap()).timeout(_requestTimeout);
    } on TimeoutException {
      debugPrint('Task update queued offline');
    } catch (e) {
      debugPrint('Error updating task: $e');
      throw Exception('Failed to update task: $e');
    }
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    try {
      final collection = _getTasksCollection();
      await collection.doc(taskId).delete().timeout(_requestTimeout);
    } on TimeoutException {
      debugPrint('Task delete queued offline');
    } catch (e) {
      debugPrint('Error deleting task: $e');
      throw Exception('Failed to delete task: $e');
    }
  }

  // Mark a task as completed
  Future<void> markTaskCompleted(String taskId) async {
    try {
      final collection = _getTasksCollection();
      await collection.doc(taskId).update({
        'status': TaskStatus.completed.name,
      }).timeout(_requestTimeout);
    } on TimeoutException {
      debugPrint('Task completion queued offline');
    } catch (e) {
      debugPrint('Error marking task as completed: $e');
      throw Exception('Failed to mark task as completed: $e');
    }
  }
}
