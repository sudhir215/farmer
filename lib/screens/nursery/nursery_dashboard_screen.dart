import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../theme/app_theme.dart';
import 'add_stock_page.dart';
import 'mystockpage.dart';

class NurseryOwnerScreen extends StatefulWidget {
  const NurseryOwnerScreen({super.key});

  @override
  State<NurseryOwnerScreen> createState() => _NurseryOwnerScreenState();
}

class _NurseryOwnerScreenState extends State<NurseryOwnerScreen> {
  int _currentIndex = 0;
  final ImagePicker _picker = ImagePicker();
  File? _pickedImage;

  Future<void> _onNavTap(int index) async {
    if (index == 1) {
      // Add tab tapped
      final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked != null) {
        setState(() {
          _pickedImage = File(picked.path);
        });
        // navigate to the form screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddStockPage(imageFile: _pickedImage!),
          ),
        );
      }
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lightGreen = Color.lerp(AppColors.green, AppColors.blue, 0.85)!;
    final lightBlue = Color.lerp(AppColors.blue, AppColors.green, 0.85)!;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [lightGreen, lightBlue],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          title: const Text(
            'Dashboard',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(child: _StatCard(
                      title: "Today's Views",
                      value: '320',
                      icon: Icons.visibility,
                      color: AppColors.blue,
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: _StatCard(
                      title: "Today's Orders",
                      value: '12',
                      icon: Icons.shopping_bag_outlined,
                      color: AppColors.green,
                    )),
                  ],
                ),
                const SizedBox(height: 12),
                _StatCard(
                  title: "Today's Sales",
                  value: '₹1,540',
                  icon: Icons.currency_rupee,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 20),
                // _ActionButton(
                //   title: 'Add Stock',
                //   icon: Icons.add_box_outlined,
                //   onTap: () async {
                //     // Also allow tapping the button instead of nav bar
                //     final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
                //     if (picked != null) {
                //       setState(() {
                //         _pickedImage = File(picked.path);
                //       });
                //       Navigator.push(
                //         context,
                //         MaterialPageRoute(
                //           builder: (_) => AddStockPage(imageFile: _pickedImage!),
                //         ),
                //       );
                //     }
                //   },
                // ),
                const SizedBox(height: 12),
                _ActionButton(
                  title: 'My Stock',
                  icon: Icons.inventory_2_outlined,
                  onTap: () {Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => MyStockPage ()),
);
                    // Navigate to “My Stock” screen (implement this)
                  },
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onNavTap,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Add'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 10,
      shadowColor: Colors.black.withOpacity(0.12),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: AppColors.textSecondary)),
                  const SizedBox(height: 6),
                  Text(value, style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    color: AppColors.textPrimary,
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 10,
      shadowColor: Colors.black.withOpacity(0.12),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.blue.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppColors.blue),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
