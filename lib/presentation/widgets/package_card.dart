import 'package:flutter/material.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/package_model.dart';
import '../utils/app_colors.dart';
import 'package:intl/intl.dart';

class PackageCard extends StatelessWidget {
  final Package package;
  final bool isSelected;
  final VoidCallback onTap;

  const PackageCard({
    super.key,
    required this.package,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat('#,###', 'ar');
    final hasCircleBadge = package.name != 'أساسية';
    final circleNumber = package.name == 'احترافي' ? '7' : (package.name == 'بلس' ? '18' : '');
    
    // Get badge text based on package name
    String? badgeText;
    if (package.name == 'احترافي') {
      badgeText = 'الأكثر مبيعاً';
    } else if (package.name == 'بلس') {
      badgeText = 'أفضل قيمة مقابل سعر';
    } else if (package.name == 'سوبر') {
      badgeText = 'أعلى مشاهدة';
    }

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border.withOpacity(0.5),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Checkbox
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.border,
                            width: 2,
                          ),
                          color: isSelected ? AppColors.primary : Colors.transparent,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 14,
                              )
                            : null,
                      ),
                      
                     SizedBox(width: 10,),
                      
                      // Package
                      Text(
                        package.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? AppColors.primary : AppColors.textPrimary,
                              fontSize: 18,
                            ),
                      ),
                      
                      
                      Spacer(),
                      // Price 
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                numberFormat.format(package.price),
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      color: AppColors.error,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.error,
                                      decorationThickness: 2,
                                    ),
                              ),
                              Text(
                                'ج.م',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.error,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Duration
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Text(
                      //   'صلاحية الأعلان ${package.duration} يوم',
                      //   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      //         fontSize: 13,
                      //       ),
                      // ),
                      // const SizedBox(width: 8),
                      // const Icon(
                      //   Icons.access_time,
                      //   size: 18,
                      //   color: AppColors.textPrimary,
                      // ),
                    ],
                  ),
                ),
                
                // Features with Half Circle Badge
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: package.features.map((feature) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: _getFeatureIcon(feature),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: RichText(
                                      textAlign: TextAlign.start,
                                      text: TextSpan(
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              height: 1.5,
                                              fontSize: 13,
                                            ),
                                        children: _buildFeatureTextSpans(feature, context),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      
                      
                      if (hasCircleBadge) ...[
                        const SizedBox(width: 16),
                        ClipRect(
                          child: Align(
                            alignment: Alignment.topCenter,
                            heightFactor: 0.65,
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.success,
                                  width: 3,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    circleNumber,
                                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                          color: AppColors.success,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          height: 1,
                                        ),
                                  ),
                                  const SizedBox(height: 0),
                                  Text(
                                    'ضعف عدد',
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppColors.textSecondary,
                                          fontSize: 8,
                                          height: 1.0,
                                        ),
                                  ),
                                  Text(
                                    'المشاهدات',
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppColors.textSecondary,
                                          fontSize: 8,
                                          height: 1.0,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          

          if (package.name == 'بلس')
            Positioned(
              left: 12,
              bottom: 28,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE5DD),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'أفضل قيمة مقابل سعر',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<TextSpan> _buildFeatureTextSpans(String feature, BuildContext context) {

    if (feature.contains('(') && feature.contains(')')) {
      final parts = feature.split('(');
      final mainText = parts[0].trim();
      final redText = '(' + parts[1];
      
      return [
        TextSpan(text: mainText + '\n'),
        TextSpan(
          text: redText,
          style: const TextStyle(
            color: AppColors.error,
            fontSize: 12,
          ),
        ),
      ];
    }
    return [TextSpan(text: feature)];
  }

  Widget _getFeatureIcon(String feature) {

    if (feature.contains('صلاحية')) {
      return const Icon(
        Icons.schedule,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('رفع') && feature.contains('القائمة')) {
      return const Icon(
        Icons.rocket_launch,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('تثبيت') && feature.contains('صحي')) {
      return const Icon(
        Icons.push_pin,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('ظهور') && feature.contains('محافظات')) {
      return const Icon(
        Icons.language,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('اعلان') && feature.contains('مميز')) {
      return const Icon(
        Icons.verified,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('الجمراء')) {
      return const Icon(
        Icons.analytics,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('كل 3 أيام')) {
      return const Icon(
        Icons.arrow_upward,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else if (feature.contains('كل 2 يوم')) {
      return const Icon(
        Icons.trending_up,
        size: 20,
        color: AppColors.textPrimary,
      );
    } else {
      return const Icon(
        Icons.star,
        size: 20,
        color: AppColors.textPrimary,
      );
    }
  }
}