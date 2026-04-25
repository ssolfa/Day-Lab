import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(child: Text('홈 (Today)')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: navigate to CreateTestScreen
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
