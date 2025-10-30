import 'package:flutter/material.dart';
import 'package:mahmoud_abdelaziz_flutter_task/presentation/utils/app_colors.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedCategory;
  String? selectedLocation;
  String? selectedType;
  String? selectedRooms;
  String? selectedPrice;
  String? selectedPayment;
  String? selectedStatus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('فلترة', style: Theme.of(context).textTheme.headlineSmall),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                selectedCategory = null;
                selectedLocation = null;
                selectedType = null;
                selectedRooms = null;
                selectedPrice = null;
                selectedPayment = null;
                selectedStatus = null;
              });
            },
            child: Text(
              'رجوع للافتراضي',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Section
                  _buildSectionTitle(context, 'الفئة'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.home_outlined,
                        color: AppColors.badge,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'عقارات',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Location Section
                  _buildSectionTitle(context, 'الموقع'),
                  const SizedBox(height: 12),
                  _buildLocationSelector(context),
                  const SizedBox(height: 24),

                  // Monthly Installments Section
                  _buildSectionTitle(context, 'الأقساط الشهرية'),
                  const SizedBox(height: 12),
                  _buildTextFields(context),
                  const SizedBox(height: 24),

                  // Type Section
                  _buildSectionTitle(context, 'النوع'),
                  const SizedBox(height: 12),
                  _buildChipOptions(
                    context,
                    ['كونين هاوس', 'بدون هاوس', 'الكل'],
                    selectedType,
                    (value) => setState(() => selectedType = value),
                  ),
                  const SizedBox(height: 24),

                  // Number of Rooms Section
                  _buildSectionTitle(context, 'عدد الغرف'),
                  const SizedBox(height: 12),
                  _buildChipOptions(
                    context,
                    ['الكل', 'غرفتين', '3 غرف', '4 غرف'],
                    selectedRooms,
                    (value) => setState(() => selectedRooms = value),
                  ),
                  const SizedBox(height: 24),

                  // Price Section
                  _buildSectionTitle(context, 'السعر'),
                  const SizedBox(height: 12),
                  _buildChipOptions(
                    context,
                    ['أقل سعر', 'أكثر سعر'],
                    selectedPrice,
                    (value) => setState(() => selectedPrice = value),
                  ),
                  const SizedBox(height: 24),

                  // Payment Method Section
                  _buildSectionTitle(context, 'طريقة الدفع'),
                  const SizedBox(height: 12),
                  _buildChipOptions(
                    context,
                    ['أي', 'تقسيط', 'كاش'],
                    selectedPayment,
                    (value) => setState(() => selectedPayment = value),
                  ),
                  const SizedBox(height: 24),

                  // Property Status Section
                  _buildSectionTitle(context, 'حالة العقار'),
                  const SizedBox(height: 12),
                  _buildChipOptions(
                    context,
                    ['أي', 'جاهز', 'قيد الأنشاء'],
                    selectedStatus,
                    (value) => setState(() => selectedStatus = value),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Bottom Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'مشاهدة +10,000 نتائج',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }

  Widget _buildLocationSelector(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Open location picker
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                selectedLocation ?? 'مختار',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selectedLocation != null
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ),
            const Icon(
              Icons.location_on_outlined,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFields(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              'من',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              'إلى',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChipOptions(
    BuildContext context,
    List<String> options,
    String? selectedValue,
    Function(String) onSelected,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = selectedValue == option;
        return GestureDetector(
          onTap: () => onSelected(option),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Text(
              option,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
