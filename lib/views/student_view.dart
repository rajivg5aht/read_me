import 'package:flutter/material.dart';
import 'package:read_me/models/student_model.dart';


class StudentView extends StatefulWidget {
  const StudentView({super.key});

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  String _gender = 'Male';
  String _batch = '36-A';
  final List<String> _batches = ['36-A', '36-B', '35-A', '35-B'];
  List<Student> _studentList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _firstNameController,
              decoration: const InputDecoration(labelText: 'First Name'),
            ),
            TextField(
              controller: _lastNameController,
              decoration: const InputDecoration(labelText: 'Last Name'),
            ),
            const SizedBox(height: 16),
            const Text('Gender'),
            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() {
                      _gender = value!;
                    });
                  },
                ),
                const Text('Male'),
                Radio<String>(
                  value: 'Female',
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() {
                      _gender = value!;
                    });
                  },
                ),
                const Text('Female'),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: _batch,
              onChanged: (String? newValue) {
                setState(() {
                  _batch = newValue!;
                });
              },
              items: _batches.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _studentList.add(Student(
                    firstName: _firstNameController.text,
                    lastName: _lastNameController.text,
                    gender: _gender,
                    batch: _batch,
                  ));
                });
              },
              child: const Text('Add Student'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _studentList.length,
                itemBuilder: (context, index) {
                  final student = _studentList[index];
                  return ListTile(
                    title: Text('${student.firstName} ${student.lastName}'),
                    subtitle: Text('Gender: ${student.gender}, Batch: ${student.batch}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
