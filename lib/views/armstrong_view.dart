import 'package:flutter/material.dart';
import 'package:read_me/models/armstrong_model.dart';


class ArmstrongView extends StatefulWidget {
  const ArmstrongView({super.key});

  @override
  State<ArmstrongView> createState() => _ArmstrongViewState();
}

class _ArmstrongViewState extends State<ArmstrongView> {
  final _numberController = TextEditingController();
  bool? isArmstrongResult;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Armstrong Number')),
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
                final model = ArmstrongModel();
                setState(() {
                  isArmstrongResult = model.isArmstrong(int.parse(_numberController.text));
                });
              },
              child: const Text('Check Armstrong'),
            ),
            const SizedBox(height: 16),
            if (isArmstrongResult != null)
              Text(
                isArmstrongResult! ? 'It is an Armstrong number' : 'It is NOT an Armstrong number',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}
