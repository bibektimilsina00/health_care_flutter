import 'package:flutter/material.dart';

class DoctorScheduleScreen extends StatelessWidget {
  const DoctorScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.schedule, size: 64, color: Colors.orange),
            SizedBox(height: 16),
            Text('Schedule Management'),
            SizedBox(height: 8),
            Text('Manage your appointments'),
          ],
        ),
      ),
    );
  }
}
