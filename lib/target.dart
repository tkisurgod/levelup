import 'package:flutter/material.dart';

class UserTargets extends StatelessWidget {
  const UserTargets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Targets'),
      ),
      body: const Center(
        child: Text('This is the user targets screen.'),
      ),
    );
  }
}