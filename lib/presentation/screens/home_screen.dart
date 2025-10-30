import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/products/product_state.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/products/products_cubit.dart';
import '../utils/app_colors.dart';
import '../widgets/product_card.dart';
import '../widgets/category_tab.dart';
import 'filter_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'كل العروض';
  final List<String> categories = [
    'كل العروض',
    'ملابس',
    'هوديز',
    'باقات',
    'إكسسوارات',
  ];

  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Custom AppBar
          Container(
            color: AppColors.surface,
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'استكشف العروض',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                            textAlign: TextAlign.right,
                          ),
                        ),

                        const SizedBox(width: 12),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const FilterScreen(),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'الكل',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(width: 5),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Icon(
                                  Icons.arrow_back,
                                  color: Colors.grey[600]!,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Categories Tabs
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      reverse: true,
                      child: Row(
                        children: categories.map((category) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: CategoryTab(
                              label: category,
                              isSelected: selectedCategory == category,
                              onTap: () {
                                setState(() {
                                  selectedCategory = category;
                                });
                                context.read<ProductsCubit>().loadProducts(
                                  category: category == 'كل العروض'
                                      ? null
                                      : category,
                                );
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  // Icon Categories with Images
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildIconCategory(
                            context,
                            'موضة رجال',
                            'assets/images/man.png',
                            60,
                            40,
                          ),
                          _buildIconCategory(
                            context,
                            'ساعات',
                            'assets/images/watch.png',
                            60,
                            40,
                          ),
                          _buildIconCategory(
                            context,
                            'موبايلات',
                            'assets/images/iphone.png',
                            60,
                            40,
                          ),
                          _buildIconCategory(
                            context,
                            'منتجات تجميل',
                            'assets/images/makup.png',
                            60,
                            40,
                          ),

                          _buildIconCategory(
                            context,
                            'عقارات',
                            'assets/images/house.jpg',
                            60,
                            40,
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40),
                  // Filter Info Bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.tab.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check,
                            color: AppColors.success2,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'شحن مجاني',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 12,
                                  color: AppColors.success2,
                                ),
                          ),
                          const Spacer(),
                          Text(
                            'لأي عرض تطلبة دلوقتي !',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 10,
                                  color: AppColors.textSecondary,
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

          // Products Grid
          Expanded(
            child: BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is ProductsError) {
                  return Center(
                    child: Text(
                      'حدث خطأ: ${state.message}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: AppColors.error),
                    ),
                  );
                }

                if (state is ProductsLoaded) {
                  if (state.products.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.inbox_outlined,
                            size: 64,
                            color: AppColors.textTertiary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'لا توجد منتجات',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return ProductCard(
                        product: product,
                        productIndex: index,
                        onFavoriteToggle: () {
                          context.read<ProductsCubit>().toggleFavorite(product);
                        },
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconCategory(
    BuildContext context,
    String label,
    String image,
    double width,
    double height,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Column(
        children: [
          Container(
            width: 73,
            height: 56,
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.cardBackground2,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border.withOpacity(0.3)),
            ),
            child: Image.asset(
              image,
              width: width,
              height: height,
              fit: BoxFit.fitHeight,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 11,
                height: 1.2,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
