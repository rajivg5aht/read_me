import 'package:flutter/material.dart';
import 'package:read_me/models/palindrome_model.dart';


class PalindromeView extends StatefulWidget {
  const PalindromeView({super.key});

  @override
  State<PalindromeView> createState() => _PalindromeViewState();
}

class _PalindromeViewState extends State<PalindromeView> {
  final _numberController = TextEditingController();
  bool? isPalindromeResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Palindrome Number')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _numberController,
              decoration: const InputDecoration(labelText: 'Enter Number'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final model = PalindromeModel();
                setState(() {
                  isPalindromeResult = model.isPalindrome(int.parse(_numberController.text));
                });
              },
              child: const Text('Check Palindrome'),
            ),
            const SizedBox(height: 16),
            if (isPalindromeResult != null)
              Text(
                isPalindromeResult! ? 'It is a Palindrome' : 'It is NOT a Palindrome',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}
