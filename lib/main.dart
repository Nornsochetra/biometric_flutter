import 'package:flutter/material.dart';
// Make sure to import your service file here
import 'package:biometric_testing/services/biometric_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Face ID Auth Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 1. Initialize your service
  final BiometricService _biometricService = BiometricService();
  bool _isAuthenticated = false;

  // 2. Create the trigger function
  Future<void> _handleLogin() async {
    final bool success = await _biometricService.authenticate();

    setState(() {
      _isAuthenticated = success;
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication Successful!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication Failed or Cancelled.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Visual indicator of auth status
            Icon(
              _isAuthenticated ? Icons.lock_open : Icons.lock,
              size: 80,
              color: _isAuthenticated ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 20),
            Text(
              _isAuthenticated ? 'Welcome Back!' : 'Please log in to continue',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _handleLogin,
              icon: const Icon(Icons.face),
              label: const Text('Login with Face ID'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}