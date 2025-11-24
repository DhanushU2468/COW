import 'package:cowcare/domain/models/cow.dart';
import 'package:cowcare/presentation/providers/cow_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddCowScreen extends ConsumerStatefulWidget {
  const AddCowScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AddCowScreen> createState() => _AddCowScreenState();
}

class _AddCowScreenState extends ConsumerState<AddCowScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tagController = TextEditingController();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _ageController = TextEditingController();

  @override
  void dispose() {
    _tagController.dispose();
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Cow'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tagController,
                decoration: const InputDecoration(labelText: 'Tag (Required)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a tag';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name (Optional)'),
              ),
              TextFormField(
                controller: _breedController,
                decoration: const InputDecoration(labelText: 'Breed (Required)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a breed';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(labelText: 'Age in Months (Required)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Add Cow'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newCow = Cow(
        id: 'cow-${DateTime.now().millisecondsSinceEpoch}',
        tag: _tagController.text,
        name: _nameController.text.isNotEmpty ? _nameController.text : null,
        breed: _breedController.text,
        ageMonths: int.parse(_ageController.text),
        status: 'normal',
        lastSeen: DateTime.now(),
        lastVitals: Vitals(
          temp: 38.0,
          hr: 70,
          activity: 0.5,
          ts: DateTime.now(),
        ),
        location: Location(lat: 0.0, lon: 0.0), // Default location
        hardwareComponents: [], // No hardware initially
      );

      ref.read(cowProvider.notifier).addCow(newCow);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cow added successfully!')),
      );

      Navigator.of(context).pop();
    }
  }
}
