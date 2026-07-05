import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:voro_ai/core/theme/app_colors.dart';
import 'package:voro_ai/core/theme/app_typography.dart';
import 'package:voro_ai/core/theme/app_dimensions.dart';
import 'package:voro_ai/core/constants/app_strings.dart';
import 'package:voro_ai/core/constants/app_enums.dart';

class AddDocumentScreen extends ConsumerStatefulWidget {
  const AddDocumentScreen({super.key});

  @override
  ConsumerState<AddDocumentScreen> createState() => _AddDocumentScreenState();
}

class _AddDocumentScreenState extends ConsumerState<AddDocumentScreen> {
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  DocumentType _selectedType = DocumentType.other;
  DateTime? _expiryDate;
  String? _source;

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _pickExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              surface: AppColors.card,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) setState(() => _expiryDate = date);
  }

  void _save() {
    if (_nameController.text.trim().isEmpty) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(AppStrings.addDocument, style: AppTypography.headlineSmall),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Source Picker
            Text('Source', style: AppTypography.titleMedium).animate().fadeIn(duration: 300.ms),
            const SizedBox(height: AppDimensions.spacingM),
            Row(
              children: [
                Expanded(
                  child: _SourceButton(
                    icon: Icons.camera_alt_rounded,
                    label: 'Camera',
                    isSelected: _source == 'camera',
                    onTap: () => setState(() => _source = 'camera'),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingM),
                Expanded(
                  child: _SourceButton(
                    icon: Icons.photo_library_rounded,
                    label: 'Gallery',
                    isSelected: _source == 'gallery',
                    onTap: () => setState(() => _source = 'gallery'),
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 300.ms, delay: 50.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Document Type
            Text('Document Type', style: AppTypography.titleMedium).animate().fadeIn(duration: 300.ms, delay: 100.ms),
            const SizedBox(height: AppDimensions.spacingM),
            Wrap(
              spacing: AppDimensions.spacingS,
              runSpacing: AppDimensions.spacingS,
              children: DocumentType.values.map((type) {
                final isSelected = type == _selectedType;
                return GestureDetector(
                  onTap: () => setState(() => _selectedType = type),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM, vertical: AppDimensions.paddingS),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.card,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                      border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                    ),
                    child: Text(type.label, style: AppTypography.labelMedium.copyWith(color: isSelected ? AppColors.primary : AppColors.textSecondary)),
                  ),
                );
              }).toList(),
            ).animate().fadeIn(duration: 300.ms, delay: 150.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Name Input
            Text('Document Name', style: AppTypography.titleMedium).animate().fadeIn(duration: 300.ms, delay: 200.ms),
            const SizedBox(height: AppDimensions.spacingS),
            TextField(
              controller: _nameController,
              style: AppTypography.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Enter document name',
                hintStyle: AppTypography.bodyLarge.copyWith(color: AppColors.textInactive),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 250.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Expiry Date
            Text('Expiry Date (Optional)', style: AppTypography.titleMedium).animate().fadeIn(duration: 300.ms, delay: 300.ms),
            const SizedBox(height: AppDimensions.spacingS),
            GestureDetector(
              onTap: _pickExpiryDate,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.paddingL),
                decoration: BoxDecoration(
                  color: AppColors.cardSecondary,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, color: AppColors.textInactive, size: 20),
                    const SizedBox(width: AppDimensions.spacingM),
                    Text(
                      _expiryDate != null
                          ? '${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}'
                          : 'Select expiry date',
                      style: AppTypography.bodyMedium.copyWith(
                        color: _expiryDate != null ? AppColors.textPrimary : AppColors.textInactive,
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 350.ms),

            const SizedBox(height: AppDimensions.spacingXXL),

            // Notes
            Text('Notes (Optional)', style: AppTypography.titleMedium).animate().fadeIn(duration: 300.ms, delay: 400.ms),
            const SizedBox(height: AppDimensions.spacingS),
            TextField(
              controller: _notesController,
              style: AppTypography.bodyMedium,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Add any notes...',
                hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textInactive),
                alignLabelWithHint: true,
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 450.ms),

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
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.buttonRadius)),
                  elevation: 0,
                ),
                child: Text('Save Document', style: AppTypography.buttonText),
              ),
            ).animate().fadeIn(duration: 300.ms, delay: 500.ms).slideY(begin: 0.1, end: 0),

            const SizedBox(height: AppDimensions.spacingXXL),
          ],
        ),
      ),
    );
  }
}

class _SourceButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SourceButton({required this.icon, required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppDimensions.paddingXXL),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.15) : AppColors.card,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: isSelected ? 1.5 : 1),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? AppColors.primary : AppColors.textInactive, size: 32),
            const SizedBox(height: AppDimensions.spacingS),
            Text(label, style: AppTypography.labelMedium.copyWith(color: isSelected ? AppColors.primary : AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}




