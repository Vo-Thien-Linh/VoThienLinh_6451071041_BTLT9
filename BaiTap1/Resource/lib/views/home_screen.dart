import 'package:flutter/material.dart';
import 'package:baitap1/models/task.dart';
import 'package:baitap1/services/firestore_service.dart';
import 'package:baitap1/widgets/task_card.dart';
import 'package:baitap1/widgets/empty_tasks_widget.dart';
import 'package:baitap1/widgets/loading_widget.dart';
import 'package:baitap1/widgets/error_widget.dart' as custom_error;
import 'package:baitap1/widgets/dialogs/add_task_dialog.dart';
import 'package:baitap1/widgets/dialogs/delete_confirmation_dialog.dart';
import 'package:baitap1/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(
        onAddTask: (title) async {
          await _firestoreService.addTask(title);
        },
      ),
    );
  }

  void _showDeleteConfirmation(String taskId) {
    showDialog(
      context: context,
      builder: (context) => DeleteConfirmationDialog(
        onConfirm: () async {
          await _firestoreService.deleteTask(taskId);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        centerTitle: true,
        elevation: 0,
      ),
      body: StreamBuilder<List<Task>>(
        stream: _firestoreService.getTasksStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }

          if (snapshot.hasError) {
            return custom_error.ErrorWidget(error: snapshot.error.toString());
          }

          final tasks = snapshot.data ?? [];

          if (tasks.isEmpty) {
            return const EmptyTasksWidget();
          }

          return ListView.builder(
            itemCount: tasks.length,
            padding: const EdgeInsets.all(8),
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskCard(
                task: task,
                onStatusChanged: (isDone) async {
                  await _firestoreService.updateTaskStatus(task.id, isDone);
                },
                onDelete: () => _showDeleteConfirmation(task.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        tooltip: AppConstants.addTaskTooltip,
        child: const Icon(Icons.add),
      ),
    );
  }
}
