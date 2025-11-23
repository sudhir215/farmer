import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/crop_variety.dart';
import '../common/nursery_farmers_page.dart';

class CropVarietiesPage extends StatefulWidget {
  final String cropType;
  final String? selectedVariety;

  const CropVarietiesPage({
    super.key,
    required this.cropType,
    this.selectedVariety,
  });

  @override
  State<CropVarietiesPage> createState() => _CropVarietiesPageState();
}

class _CropVarietiesPageState extends State<CropVarietiesPage> {
  @override
  Widget build(BuildContext context) {
    final varieties = CropVariety.getVarietiesByCategory(widget.cropType);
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
            '${widget.cropType} Varieties',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select a variety to see available nurseries:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: varieties.length,
                    itemBuilder: (context, index) {
                      final variety = varieties[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _VarietyCard(
                          variety: variety,
                          isSelected: variety.id == widget.selectedVariety,
                          onTap: () {
                            // Navigate to nursery farmers page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NurseryFarmersPage(
                                  cropType: widget.cropType,
                                  selectedVariety: variety.name,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VarietyCard extends StatelessWidget {
  final CropVariety variety;
  final bool isSelected;
  final VoidCallback onTap;

  const _VarietyCard({
    required this.variety,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 4,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: isSelected ? Border.all(color: AppColors.green, width: 2) : null,
          ),
          child: Row(
            children: [
              // Variety Image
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
                    variety.imageUrl,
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
              // Variety Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      variety.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      variety.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.currency_rupee,
                          size: 14,
                          color: AppColors.green,
                        ),
                        Text(
                          '₹${variety.averagePrice.toStringAsFixed(0)}/kg',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.green,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.schedule,
                          size: 14,
                          color: AppColors.green,
                        ),
                        Text(
                          '${variety.maturityDays} days',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}