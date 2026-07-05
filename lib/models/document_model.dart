import 'package:voro_ai/core/constants/app_enums.dart';

class DocumentModel {
  final String id;
  final String title;
  final String? imagePath;
  final String? imageUrl;
  final ScreenshotCategory category;
  final List<String> tags;
  final String? ocrText;
  final String? aiSummary;
  final DateTime createdAt;
  final DateTime? modifiedAt;
  final String? collectionId;
  final bool isFavorite;
  final Map<String, dynamic>? metadata;
  final String? detectedLanguage;
  final List<String>? detectedBrands;
  final List<String>? detectedPhones;
  final List<String>? detectedEmails;
  final List<String>? detectedLinks;
  final String? detectedLocation;
  final DocumentType documentType;
  final DateTime? expiryDate;
  final bool hasReminder;
  final DateTime? reminderDate;
  final bool isEncrypted;
  final String? vaultNotes;

  const DocumentModel({
    required this.id,
    required this.title,
    this.imagePath,
    this.imageUrl,
    required this.category,
    this.tags = const [],
    this.ocrText,
    this.aiSummary,
    required this.createdAt,
    this.modifiedAt,
    this.collectionId,
    this.isFavorite = false,
    this.metadata,
    this.detectedLanguage,
    this.detectedBrands,
    this.detectedPhones,
    this.detectedEmails,
    this.detectedLinks,
    this.detectedLocation,
    required this.documentType,
    this.expiryDate,
    this.hasReminder = false,
    this.reminderDate,
    this.isEncrypted = true,
    this.vaultNotes,
  });

  bool get isExpired =>
      expiryDate != null && expiryDate!.isBefore(DateTime.now());

  int? get daysUntilExpiry => expiryDate != null
      ? expiryDate!.difference(DateTime.now()).inDays
      : null;

  DocumentModel copyWith({
    String? id,
    String? title,
    String? imagePath,
    String? imageUrl,
    ScreenshotCategory? category,
    List<String>? tags,
    String? ocrText,
    String? aiSummary,
    DateTime? createdAt,
    DateTime? modifiedAt,
    String? collectionId,
    bool? isFavorite,
    Map<String, dynamic>? metadata,
    String? detectedLanguage,
    List<String>? detectedBrands,
    List<String>? detectedPhones,
    List<String>? detectedEmails,
    List<String>? detectedLinks,
    String? detectedLocation,
    DocumentType? documentType,
    DateTime? expiryDate,
    bool? hasReminder,
    DateTime? reminderDate,
    bool? isEncrypted,
    String? vaultNotes,
  }) {
    return DocumentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      imagePath: imagePath ?? this.imagePath,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      ocrText: ocrText ?? this.ocrText,
      aiSummary: aiSummary ?? this.aiSummary,
      createdAt: createdAt ?? this.createdAt,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      collectionId: collectionId ?? this.collectionId,
      isFavorite: isFavorite ?? this.isFavorite,
      metadata: metadata ?? this.metadata,
      detectedLanguage: detectedLanguage ?? this.detectedLanguage,
      detectedBrands: detectedBrands ?? this.detectedBrands,
      detectedPhones: detectedPhones ?? this.detectedPhones,
      detectedEmails: detectedEmails ?? this.detectedEmails,
      detectedLinks: detectedLinks ?? this.detectedLinks,
      detectedLocation: detectedLocation ?? this.detectedLocation,
      documentType: documentType ?? this.documentType,
      expiryDate: expiryDate ?? this.expiryDate,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderDate: reminderDate ?? this.reminderDate,
      isEncrypted: isEncrypted ?? this.isEncrypted,
      vaultNotes: vaultNotes ?? this.vaultNotes,
    );
  }
}




