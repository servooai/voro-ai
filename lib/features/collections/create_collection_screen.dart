import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';

class CreateCollectionScreen extends ConsumerStatefulWidget {
  const CreateCollectionScreen({super.key});

  @override
  ConsumerState<CreateCollectionScreen> createState() =>
      _CreateCollectionScreenState();
}

class _CreateCollectionScreenState
    extends ConsumerState<CreateCollectionScreen> {
  final _nameController = TextEditingController();
  IconData _selectedIcon = Icons.folder_rounded;
  Color _selectedColor = AppColors.primary;

  static const List<IconData> _iconOptions = [
    Icons.folder_rounded,
    Icons.star_rounded,
    Icons.favorite_rounded,
    Icons.work_rounded,
    Icons.school_rounded,
    Icons.home_rounded,
    Icons.flight_rounded,
    Icons.restaurant_rounded,
    Icons.shopping_bag_rounded,
    Icons.fitness_center_rounded,
    Icons.music_note_rounded,
    Icons.camera_alt_rounded,
    Icons.sports_esports_rounded,
    Icons.pets_rounded,
    Icons.local_hospital_rounded,
    Icons.directions_car_rounded,
    Icons.beach_access_rounded,
    Icons.book_rounded,
    Icons.code_rounded,
    Icons.palette_rounded,
    Icons.movie_rounded,
    Icons.headphones_rounded,
    Icons.local_cafe_rounded,
    Icons.celebration_rounded,
  ];

  static const List<Color> _colorOptions = [
    AppColors.primary,
    AppColors.primaryLight,
    AppColors.success,
    AppColors.warning,
    AppColors.danger,
    AppColors.categoryPassport,
    AppColors.categoryShopping,
    AppColors.categoryFood,
    AppColors.categoryLocations,
    AppColors.categoryChats,
    AppColors.categoryWork,
    AppColors.categoryStudy,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    if (_nameController.text.trim().isEmpty) return;
    // Would use collectionsProvider to create
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          AppStrings.createCollection,
          style: AppTypography.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: _selectedColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                ),
                child: Icon(
                  _selectedIcon,
                  color: _selectedColor,
                  size: 40,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms)
                .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1)),
            const SizedBox(height: AppDimensions.spacingXXL),

            // Name Field
            Text(
              AppStrings.collectionName,
              style: AppTypography.titleMedium,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingS),
            TextField(
              controller: _nameController,
              style: AppTypography.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Enter collection name',
                hintStyle: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textInactive,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 150.ms),
            const SizedBox(height: AppDimensions.spacingXXL),

            // Icon Picker
            Text(
              AppStrings.chooseIcon,
              style: AppTypography.titleMedium,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingM),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                crossAxisSpacing: AppDimensions.spacingS,
                mainAxisSpacing: AppDimensions.spacingS,
              ),
              itemCount: _iconOptions.length,
              itemBuilder: (context, index) {
                final icon = _iconOptions[index];
                final isSelected = icon == _selectedIcon;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = icon),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? _selectedColor.withOpacity(0.2)
                          : AppColors.card,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusS),
                      border: Border.all(
                        color: isSelected
                            ? _selectedColor
                            : AppColors.border,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected
                          ? _selectedColor
                          : AppColors.textInactive,
                      size: AppDimensions.iconL,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 200.ms,
                      delay: (250 + index * 20).ms,
                    );
              },
            ),
            const SizedBox(height: AppDimensions.spacingXXL),

            // Color Picker
            Text(
              AppStrings.chooseColor,
              style: AppTypography.titleMedium,
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 300.ms),
            const SizedBox(height: AppDimensions.spacingM),
            Row(
              children: _colorOptions.asMap().entries.map((entry) {
                final index = entry.key;
                final color = entry.value;
                final isSelected = color == _selectedColor;
                return Padding(
                  padding: const EdgeInsets.only(
                    right: AppDimensions.spacingS,
                  ),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isSelected ? 36 : 32,
                      height: isSelected ? 36 : 32,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(
                                color: AppColors.textPrimary,
                                width: 2,
                              )
                            : null,
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: color.withOpacity(0.4),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                              ]
                            : null,
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: AppColors.textPrimary,
                              size: 18,
                            )
                          : null,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(
                      duration: 200.ms,
                      delay: (350 + index * 30).ms,
                    );
              }).toList(),
            ),
            const SizedBox(height: AppDimensions.spacingSection),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: AppDimensions.buttonHeight,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.textPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppDimensions.buttonRadius),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Save Collection',
                  style: AppTypography.buttonText,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms, delay: 400.ms)
                .slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }
}




