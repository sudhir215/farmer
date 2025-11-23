import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../theme/app_theme.dart';

class NurseryFarmersPage extends StatefulWidget {
  final String cropType;
  final String selectedVariety;

  const NurseryFarmersPage({
    super.key,
    required this.cropType,
    required this.selectedVariety,
  });

  @override
  State<NurseryFarmersPage> createState() => _NurseryFarmersPageState();
}

class _NurseryFarmersPageState extends State<NurseryFarmersPage> {
  final ImagePicker _picker = ImagePicker();
  List<XFile>? _selectedImages = [];
  bool _showUploadSection = false;

  @override
  Widget build(BuildContext context) {
    final lightGreen = Color.lerp(AppColors.green, AppColors.blue, 0.85)!;
    final lightBlue = Color.lerp(AppColors.blue, AppColors.green, 0.85)!;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [lightGreen, lightBlue],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            color: AppColors.textPrimary,
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: Text(
            '${widget.cropType} ${widget.selectedVariety} Nurseries',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.upload),
              color: AppColors.green,
              onPressed: () {
                setState(() {
                  _showUploadSection = !_showUploadSection;
                });
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (_showUploadSection) _buildPhotoUploadSection(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Nurseries (${_nurseries.length})',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: ListView.builder(
                          itemCount: _nurseries.length,
                          itemBuilder: (context, index) {
                            final nursery = _nurseries[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildNurseryCard(
                                nursery: nursery,
                                onContact: () => _contactNursery(nursery),
                                onViewDetails: () => _viewNurseryDetails(nursery),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoUploadSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upload Your Crop Photos',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Choose from Gallery'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _takePicture,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Take Photo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          if (_selectedImages!.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'Selected Photos:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedImages!.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(_selectedImages![index].path),
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 2,
                          right: 2,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedImages!.removeAt(index);
                              });
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _uploadPhotos,
                child: const Text('Upload Photos'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedImages = [image];
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error picking image: $e')),
        );
      }
    }
  }

  Future<void> _takePicture() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        setState(() {
          _selectedImages = [image];
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error taking picture: $e')),
        );
      }
    }
  }

  void _uploadPhotos() {
    // Simulate upload process
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Upload Status'),
          content: Text('Successfully uploaded ${_selectedImages!.length} photo(s) for ${widget.selectedVariety} variety!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _selectedImages = [];
                  _showUploadSection = false;
                });
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _contactNursery(Nursery nursery) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Contact ${nursery.owner}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nursery: ${nursery.name}'),
              const SizedBox(height: 8),
              Text('Price: ₹${nursery.price.toStringAsFixed(0)}/kg'),
              Text('Stock: ${nursery.stock} kg available'),
              const SizedBox(height: 8),
              const Text('Contact Information:'),
              const Text('Phone: +91-9876543210'),
              Text('Email: ${nursery.owner.toLowerCase().replaceAll(' ', '')}@gmail.com'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Here you could implement actual calling or messaging functionality
              },
              child: const Text('Contact Now'),
            ),
          ],
        );
      },
    );
  }

  void _viewNurseryDetails(Nursery nursery) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      nursery.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Owner: ${nursery.owner}'),
              Text('Location: ${nursery.location}'),
              Text('Rating: ${nursery.rating}/5.0'),
              Text('Price: ₹${nursery.price.toStringAsFixed(0)}/kg'),
              Text('Available Stock: ${nursery.stock} kg'),
              const SizedBox(height: 16),
              const Text(
                'About this nursery:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This nursery specializes in high-quality ${widget.cropType} seeds with excellent germination rates. We have been serving farmers for over 10 years with reliable and certified seed varieties.',
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _contactNursery(nursery);
                  },
                  child: const Text('Contact Nursery'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNurseryCard({
    required Nursery nursery,
    required VoidCallback onContact,
    required VoidCallback onViewDetails,
  }) {
    return Material(
      color: Colors.white,
      elevation: 4,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onViewDetails,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Nursery Image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.green.withOpacity(0.1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    nursery.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        color: AppColors.green,
                        size: 40,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Nursery Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nursery.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Owner: ${nursery.owner}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      nursery.location,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 14,
                          color: Colors.amber,
                        ),
                        Text(
                          nursery.rating.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.currency_rupee,
                          size: 14,
                          color: AppColors.green,
                        ),
                        Text(
                          '₹${nursery.price.toStringAsFixed(0)}/kg',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.green,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Stock: ${nursery.stock} kg',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  ElevatedButton(
                    onPressed: onContact,
                    child: const Text('Contact'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      textStyle: const TextStyle(fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 8),
                  IconButton(
                    onPressed: onViewDetails,
                    icon: const Icon(Icons.info_outline, size: 20),
                    color: AppColors.blue,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Nursery> get _nurseries {
    switch (widget.cropType.toLowerCase()) {
      case 'sugarcane':
        return [
          Nursery(
            id: '1',
            name: 'Green Valley Nursery',
            owner: 'Rajesh Kumar',
            location: 'Pune, Maharashtra',
            rating: 4.5,
            price: 45.0,
            stock: 500,
            imageUrl: 'assets/images/86032.png',
          ),
          Nursery(
            id: '2',
            name: 'Organic Farm Seeds',
            owner: 'Priya Sharma',
            location: 'Nashik, Maharashtra',
            rating: 4.8,
            price: 48.0,
            stock: 300,
            imageUrl: 'assets/images/10001.png',
          ),
          Nursery(
            id: '3',
            name: 'AgroTech Solutions',
            owner: 'Suresh Patil',
            location: 'Ahmednagar, Maharashtra',
            rating: 4.3,
            price: 42.0,
            stock: 750,
            imageUrl: 'assets/images/265.png',
          ),
          Nursery(
            id: '4',
            name: 'Rural Agriculture Center',
            owner: 'Anjali Deshmukh',
            location: 'Solapur, Maharashtra',
            rating: 4.6,
            price: 50.0,
            stock: 200,
            imageUrl: 'assets/images/8005.jpg',
          ),
        ];
      case 'tomato':
        return [
          Nursery(
            id: '1',
            name: 'Fresh Tomato Nursery',
            owner: 'Rajesh Kumar',
            location: 'Pune, Maharashtra',
            rating: 4.5,
            price: 35.0,
            stock: 400,
            imageUrl: 'assets/images/tomato1.jpg',
          ),
          Nursery(
            id: '2',
            name: 'Premium Seeds Co.',
            owner: 'Priya Sharma',
            location: 'Nashik, Maharashtra',
            rating: 4.8,
            price: 38.0,
            stock: 350,
            imageUrl: 'assets/images/tomato2.png',
          ),
          Nursery(
            id: '3',
            name: 'Agro Fresh Solutions',
            owner: 'Suresh Patil',
            location: 'Ahmednagar, Maharashtra',
            rating: 4.3,
            price: 32.0,
            stock: 600,
            imageUrl: 'assets/images/tomato3.png',
          ),
          Nursery(
            id: '4',
            name: 'Urban Farm Center',
            owner: 'Anjali Deshmukh',
            location: 'Solapur, Maharashtra',
            rating: 4.6,
            price: 40.0,
            stock: 250,
            imageUrl: 'assets/images/tomato4.jpg',
          ),
        ];
      case 'mango':
        return [
          Nursery(
            id: '1',
            name: 'Tropical Fruit Nursery',
            owner: 'Rajesh Kumar',
            location: 'Pune, Maharashtra',
            rating: 4.5,
            price: 150.0,
            stock: 200,
            imageUrl: 'assets/images/mango1.jpeg',
          ),
          Nursery(
            id: '2',
            name: 'Premium Mango Gardens',
            owner: 'Priya Sharma',
            location: 'Nashik, Maharashtra',
            rating: 4.8,
            price: 160.0,
            stock: 150,
            imageUrl: 'assets/images/mango2.jpg',
          ),
          Nursery(
            id: '3',
            name: 'Fruit Tree Specialists',
            owner: 'Suresh Patil',
            location: 'Ahmednagar, Maharashtra',
            rating: 4.3,
            price: 140.0,
            stock: 300,
            imageUrl: 'assets/images/mango3.jpg',
          ),
          Nursery(
            id: '4',
            name: 'Exotic Fruits Center',
            owner: 'Anjali Deshmukh',
            location: 'Solapur, Maharashtra',
            rating: 4.6,
            price: 170.0,
            stock: 120,
            imageUrl: 'assets/images/mango4.jpg',
          ),
        ];
      case 'zendu':
        return [
          Nursery(
            id: '1',
            name: 'Flower Power Nursery',
            owner: 'Rajesh Kumar',
            location: 'Pune, Maharashtra',
            rating: 4.5,
            price: 25.0,
            stock: 300,
            imageUrl: 'assets/images/zendu1.jpg',
          ),
          Nursery(
            id: '2',
            name: 'Blooming Gardens',
            owner: 'Priya Sharma',
            location: 'Nashik, Maharashtra',
            rating: 4.8,
            price: 28.0,
            stock: 250,
            imageUrl: 'assets/images/zendu2.jpg',
          ),
          Nursery(
            id: '3',
            name: 'Marigold Specialists',
            owner: 'Suresh Patil',
            location: 'Ahmednagar, Maharashtra',
            rating: 4.3,
            price: 22.0,
            stock: 400,
            imageUrl: 'assets/images/zendu3.jpg',
          ),
          Nursery(
            id: '4',
            name: 'Decorative Flowers Co.',
            owner: 'Anjali Deshmukh',
            location: 'Solapur, Maharashtra',
            rating: 4.6,
            price: 30.0,
            stock: 200,
            imageUrl: 'assets/images/zendu4.jpg',
          ),
        ];
      default:
        return [];
    }
  }
}

class Nursery {
  final String id;
  final String name;
  final String owner;
  final String location;
  final double rating;
  final double price;
  final int stock;
  final String imageUrl;

  const Nursery({
    required this.id,
    required this.name,
    required this.owner,
    required this.location,
    required this.rating,
    required this.price,
    required this.stock,
    required this.imageUrl,
  });
}