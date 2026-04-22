import 'package:flutter/material.dart';
import 'package:read_me/models/automorphic_model.dart';


class AutomorphicView extends StatefulWidget {
  const AutomorphicView({super.key});

  @override
  State<AutomorphicView> createState() => _AutomorphicViewState();
}

class _AutomorphicViewState extends State<AutomorphicView> {
  final _numberController = TextEditingController();
  bool? isAutomorphicResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Automorphic Number')),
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
                final model = AutomorphicModel();
                setState(() {
                  isAutomorphicResult = model.isAutomorphic(int.parse(_numberController.text));
                });
              },
              child: const Text('Check Automorphic'),
            ),
            const SizedBox(height: 16),
            if (isAutomorphicResult != null)
              Text(
                isAutomorphicResult! ? 'It is an Automorphic number' : 'It is NOT an Automorphic number',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}
