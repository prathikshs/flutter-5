import 'package:flutter/material.dart';
import 'user_data_model.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = ModalRoute.of(context)!.settings.arguments as Student;

    // Generate enrollment ID
    String enrollmentId = 'ENR${DateTime.now().millisecondsSinceEpoch}';

    return Scaffold(
      appBar: AppBar(title: const Text('Enrollment Confirmation')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 80,
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Enrollment Successful!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: Text('Name: ${student.name}'),
                ),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: Text('Email: ${student.email}'),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text('Age: ${student.age}'),
                ),
                ListTile(
                  leading: const Icon(Icons.school),
                  title: Text('Course: ${student.course}'),
                ),
                ListTile(
                  leading: const Icon(Icons.confirmation_number),
                  title: Text('Enrollment ID: $enrollmentId'),
                ),
                const Divider(),
                const Text(
                  'Next Steps:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Text(
                  '1. Check your email for course materials.\n'
                  '2. Join the course community.\n'
                  '3. Start learning at your own pace!',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}