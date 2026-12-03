import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Home screen: app bar, the list of tasks added since the app opened
/// (or an empty-state message), and a button that opens New Task.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppTheme.appName)),
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: const Center(child: Text('Tasks will appear here')),
      ),
    );
  }
}
