import 'package:flutter/material.dart';
import '../../utils/colors.dart';
class AddStationScreen extends StatelessWidget {
  final Function(String, String) onAdd;

  AddStationScreen({super.key, required this.onAdd});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Station"),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController),
            const SizedBox(height: 16),
            TextField(controller: priceController),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                onAdd(nameController.text, priceController.text);
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}