
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:agronursery/theme/app_theme.dart';
import 'package:agronursery/widgets/animated_text_field.dart';
import 'package:agronursery/widgets/animated_text_field.dart';


class NurseryRegisterPage extends StatefulWidget {
  const NurseryRegisterPage({super.key});

  @override
  State<NurseryRegisterPage> createState() => _NurseryRegisterPageState();
}

class _NurseryRegisterPageState extends State<NurseryRegisterPage> {
  final _ownerController    = TextEditingController();
  final _nurseryController  = TextEditingController();
  final _contactController  = TextEditingController();
  final _addressController  = TextEditingController();
  final _locationController = TextEditingController();

  @override
  void dispose() {
    _ownerController.dispose();
    _nurseryController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_ownerController.text.isEmpty ||
        _nurseryController.text.isEmpty ||
        _contactController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    // TODO: implement actual registration logic

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration successful!')),
    );

    Navigator.of(context).pushNamedAndRemoveUntil(
      '/nursery', // adjust route name as per your app
      (route) => true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.green, AppColors.blue],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo / Icon
                    Container(
                      width: 110,
                      height: 110,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.green, AppColors.blue],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 18,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.eco, color: Colors.white, size: 50),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Owner Name
                    AnimatedTextField(
                      controller: _ownerController,
                      hintText: "Owner Name",
                      delay: 0,
                    ),

                    const SizedBox(height: 16),

                    // Nursery Name
                    AnimatedTextField(
                      controller: _nurseryController,
                      hintText: "Nursery Name",
                      delay: 200,
                    ),

                    const SizedBox(height: 16),

                    // Contact Number
                    AnimatedTextField(
                      controller: _contactController,
                      hintText: "Contact Number",
                      keyboardType: TextInputType.phone,
                      delay: 400,
                    ),

                    const SizedBox(height: 16),

                    // Address
                    AnimatedTextField(
                      controller: _addressController,
                      hintText: "Address",
                      delay: 600,
                    ),

                    const SizedBox(height: 16),

                    // Current Location
                    AnimatedTextField(
                      controller: _locationController,
                      hintText: "Current Location",
                      delay: 800,
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: 120,
                      child: ElevatedButton(
                        onPressed: _handleRegister,
                        style: ElevatedButton.styleFrom(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          foregroundColor: const Color.fromARGB(255, 18, 16, 16),
                          backgroundColor: const Color.fromARGB(255, 180, 238, 236),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text("Register"),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/nursery-login');
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Already Registered? Login"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
