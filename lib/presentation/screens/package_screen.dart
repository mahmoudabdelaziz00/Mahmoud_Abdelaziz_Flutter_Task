import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahmoud_abdelaziz_flutter_task/data/models/package_model.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/package/package_cubit.dart';
import 'package:mahmoud_abdelaziz_flutter_task/logic/cubits/package/package_state.dart';
import 'package:mahmoud_abdelaziz_flutter_task/presentation/utils/app_colors.dart';
import 'package:mahmoud_abdelaziz_flutter_task/presentation/widgets/package_card.dart';


class PackagesScreen extends StatefulWidget {
  const PackagesScreen({super.key});

  @override
  State<PackagesScreen> createState() => _PackagesScreenState();
}

class _PackagesScreenState extends State<PackagesScreen> {
  Package? selectedPackage;

  @override
  void initState() {
    super.initState();
    context.read<PackagesCubit>().loadPackages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أختر الباقة اللي تناسبك',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              'أختر من باقات التمييز بل اسلفل اللي تناسب احتياجك',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
        centerTitle: true,
        toolbarHeight: 80,
      ),
      body: BlocBuilder<PackagesCubit, PackagesState>(
        builder: (context, state) {
          if (state is PackagesLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          if (state is PackagesError) {
            return Center(
              child: Text(
                'حدث خطأ: ${state.message}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.error,
                    ),
              ),
            );
          }

          if (state is PackagesLoaded) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.packages.length,
                    itemBuilder: (context, index) {
                      final package = state.packages[index];
                      return PackageCard(
                        package: package,
                        isSelected: selectedPackage?.id == package.id,
                        onTap: () {
                          setState(() {
                            selectedPackage = package;
                          });
                        },
                      );
                    },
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (selectedPackage != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'توفيرات حساب العمليات:',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'تفقد عبر المجموعات',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: AppColors.primary,
                                        decoration: TextDecoration.underline,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: selectedPackage != null
                                ? () {
                                    // Handle next action
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedPackage != null ? AppColors.primary : AppColors.border,
                              disabledBackgroundColor: AppColors.border,
                            ),
                            child: Text(
                              'التالي',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}