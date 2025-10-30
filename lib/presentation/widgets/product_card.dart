import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/product_model.dart';
import 'package:mahmoud_abdelaziz_flutter_task/presentation/utils/app_colors.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final int productIndex;
  final VoidCallback onFavoriteToggle;

  const ProductCard({
    super.key,
    required this.product,
    required this.productIndex,
    required this.onFavoriteToggle,
  });

  String _getProductImage() {
    final productImages = [
      'assets/images/hodee.png',
      'assets/images/jacket.png',
      'assets/images/shoose.png',
      'assets/images/hodee.png',
      'assets/images/jacket.png',
      'assets/images/shoose.png',
    ];

    final imageIndex = productIndex % productImages.length;

    return productImages[imageIndex];
  }

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat('#,###', 'ar');
    final productImage = _getProductImage();
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Container(
              height: 160,
              width: double.infinity,
              color: AppColors.cardBackground,
              child: Image.asset(
                productImage,
                width: double.infinity,
                height: 160,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image,
                    size: 48,
                    color: AppColors.textTertiary,
                  );
                },
              ),
            ),
          ),

          // Content Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 160,
                      child: Text(
                        product.name,
                        // 'جاكت من الصوف مبطن من الداخل',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(300),
                      ),
                      child: Icon(Icons.percent, color: Colors.white, size: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Price Section
                Row(
                  children: [
                    Text(
                      '${numberFormat.format(product.price)} ج.م/',

                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (product.originalPrice != null) ...[
                      Text(
                        '${numberFormat.format(product.originalPrice!)} ج.م',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.favorite_border_outlined),
                    ],
                  ],
                ),
                const SizedBox(height: 8),

                // Rating Section
                Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department_outlined,
                      color: AppColors.textSecondary,
                      size: 9,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'تم بيع',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontSize: 9),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '3.3k+',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontSize: 9),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Action Buttons
                Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              255,
                              0,
                              128,
                              255,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(300),
                          ),
                          child: Icon(
                            Icons.corporate_fare,
                            size: 18,
                            color: AppColors.primaryDark,
                          ),
                        ),

                        Positioned(
                          top: 1,
                          right: 1,
                          child: Icon(
                            Icons.check_circle,
                            color: AppColors.primaryDark,
                            size: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 55),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                           border: Border.all(color: AppColors.border)
                        ),
                        child: Icon(
                          Icons.shopping_cart_checkout_sharp,
                          size: 17,
                         color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                      
                          borderRadius: BorderRadius.circular(8),
                         
                        ),
                        child: Image.asset('assets/images/builer.png' ,width: 15, height: 22,),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    );
  }
}
