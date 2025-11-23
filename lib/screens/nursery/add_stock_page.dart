import 'dart:io';
import 'package:flutter/material.dart';

class AddStockPage extends StatefulWidget {
  final File imageFile;
  const AddStockPage({required this.imageFile, super.key});

  @override
  State<AddStockPage> createState() => _AddStockPageState();
}

class _AddStockPageState extends State<AddStockPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers (you can also use onSaved)
  final TextEditingController _nurseryNameController = TextEditingController();
  final TextEditingController _varietyNameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stockAvailabilityController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void dispose() {
    // Dispose controllers
    _nurseryNameController.dispose();
    _varietyNameController.dispose();
    _priceController.dispose();
    _stockAvailabilityController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // If form is valid, you can read the values
      final nurseryName = _nurseryNameController.text;
      final varietyName = _varietyNameController.text;
      final price = _priceController.text;
      final stockAvailability = _stockAvailabilityController.text;
      final contact = _contactController.text;
      final address = _addressController.text;

      print("Nursery Name: $nurseryName");
      print("Variety Name: $varietyName");
      print("Price: $price");
      print("Stock Availability: $stockAvailability");
      print("Contact: $contact");
      print("Address: $address");
      print("Image path: ${widget.imageFile.path}");

      // Here, send this data + image to your backend

      // After submit, maybe pop back:
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Stock'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.file(widget.imageFile, height: 200),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Nursery Name
                  TextFormField(
                    controller: _nurseryNameController,
                    decoration: const InputDecoration(
                      labelText: 'Nursery Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the nursery name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Variety Name
                  TextFormField(
                    controller: _varietyNameController,
                    decoration: const InputDecoration(
                      labelText: 'Variety Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the variety name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Price
                  TextFormField(
                    controller: _priceController,
                    decoration: const InputDecoration(
                      labelText: 'Price',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the price';
                      }
                      // optionally validate number
                      if (double.tryParse(value) == null) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Stock Availability
                  TextFormField(
                    controller: _stockAvailabilityController,
                    decoration: const InputDecoration(
                      labelText: 'Stock Availability',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the available stock';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Enter a valid integer';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Contact
                  TextFormField(
                    controller: _contactController,
                    decoration: const InputDecoration(
                      labelText: 'Contact',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a contact number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Address
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
