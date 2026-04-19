import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class EditStationScreen extends StatelessWidget {
  final Map station;
  final Function(String, String) onUpdate;

  EditStationScreen({
    super.key,
    required this.station,
    required this.onUpdate,
  });

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameController.text = station["name"];
    priceController.text = station["price"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Station"),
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
                onUpdate(nameController.text, priceController.text);
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Station Updated")),
                );
              },
              child: const Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}