import 'package:flutter/material.dart';

class UserHistory extends StatelessWidget {
  const UserHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User History'),
      ),
      body: const Center(
        child: Text('This is the user history screen.'),
      ),
    );
  }
}