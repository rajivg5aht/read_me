import 'package:flutter/material.dart';
import 'package:read_me/models/arithmetic_model.dart';


class ArithmeticView extends StatefulWidget {
  const ArithmeticView({super.key});

  @override
  State<ArithmeticView> createState() => _ArithmeticViewState();
}

class _ArithmeticViewState extends State<ArithmeticView> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  int? result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _firstController,
              decoration: const InputDecoration(labelText: 'First Number'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _secondController,
              decoration: const InputDecoration(labelText: 'Second Number'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final model = ArithmeticModel(
                  first: int.parse(_firstController.text),
                  second: int.parse(_secondController.text),
                );
                setState(() {
                  result = model.add();
                });
              },
              child: const Text('Add'),
            ),
            ElevatedButton(
              onPressed: () {
                final model = ArithmeticModel(
                  first: int.parse(_firstController.text),
                  second: int.parse(_secondController.text),
                );
                setState(() {
                  result = model.sub();
                });
              },
              child: const Text('Subtract'),
            ),
            const SizedBox(height: 16),
            if (result != null) Text('Result: $result', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
