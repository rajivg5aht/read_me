import 'package:flutter/material.dart';
import 'arithmetic_view.dart';
import 'armstrong_view.dart';
import 'palindrome_view.dart';
import 'automorphic_view.dart';
import 'student_view.dart';

class DashboardViewNew extends StatelessWidget {
  const DashboardViewNew({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ArithmeticView()),
              ),
              child: const Text('Arithmetic'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ArmstrongView()),
              ),
              child: const Text('Armstrong Number'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PalindromeView()),
              ),
              child: const Text('Palindrome Number'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AutomorphicView()),
              ),
              child: const Text('Automorphic Number'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StudentView()),
              ),
              child: const Text('Student Details'),
            ),
          ],
        ),
      ),
    );
  }
}
