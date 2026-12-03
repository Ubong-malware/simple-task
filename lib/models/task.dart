import 'package:flutter/material.dart';

/// One task the user has added. Tasks live only in the app's state,
/// so they disappear when the app is closed.
class Task {
  const Task({
    required this.title,
    required this.description,
    required this.deadline,
    required this.color,
  });

  final String title;
  final String description;
  final DateTime deadline;
  final Color color;
}

/// A colour the user can give a task, with a name for accessibility.
class TaskColor {
  const TaskColor(this.name, this.color);

  final String name;
  final Color color;
}

/// The colours offered on the New Task screen (light shades so dark text stays readable).
const List<TaskColor> taskColors = [
  TaskColor('Coral', Color(0xFFFFB4A2)),
  TaskColor('Mint', Color(0xFFB5EAD7)),
  TaskColor('Sky', Color(0xFFA2D2FF)),
  TaskColor('Lemon', Color(0xFFFFF1A8)),
  TaskColor('Lavender', Color(0xFFCDB4DB)),
];
