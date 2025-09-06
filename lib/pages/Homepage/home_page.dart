import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Shopping App'),
        actions: [
          TextButton(
            onPressed: () => context.go('/register'),
            child: const Text('Register', style: TextStyle(color: Colors.black)),
          ),
          TextButton(
            onPressed: () => context.go('/login'),
            child: const Text('Login', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
      body: const Center(
        child: Text(
          'Welcome to Plant Shopping App',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
