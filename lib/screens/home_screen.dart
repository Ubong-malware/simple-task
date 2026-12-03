import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_tile.dart';

/// Home screen: app bar, the list of tasks added since the app opened
/// (or an empty-state message), and a button that opens New Task.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// Tasks are kept only in this state, so they are cleared when the app closes.
  final List<Task> _tasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppTheme.appName)),
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: _tasks.isEmpty
            ? const EmptyState()
            : ListView.builder(
                padding: const EdgeInsets.only(top: 12, bottom: 96),
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return TaskTile(key: ObjectKey(task), task: task);
                },
              ),
      ),
    );
  }
}
