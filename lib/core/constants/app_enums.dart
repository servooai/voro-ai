enum ScreenshotCategory {
  screenshots('Screenshots', '📸'),
  receipts('Receipts', '🧾'),
  shopping('Shopping', '🛍'),
  cards('Cards', '💳'),
  ids('IDs', '🪪'),
  passport('Passport', '🛂'),
  driverLicense('Driver License', '🚗'),
  documents('Documents', '🏠'),
  pdfs('PDFs', '📄'),
  tickets('Tickets', '🎫'),
  work('Work', '💼'),
  study('Study', '🎓'),
  chats('Chats', '💬'),
  locations('Locations', '📍'),
  food('Food', '🍔'),
  finance('Finance', '💰'),
  health('Health', '❤️'),
  favorites('Favorites', '⭐');

  const ScreenshotCategory(this.label, this.emoji);
  final String label;
  final String emoji;
}

enum DocumentType {
  passport('Passport'),
  nationalId('National ID'),
  driverLicense('Driver License'),
  insurance('Insurance'),
  warranty('Warranty'),
  birthCertificate('Birth Certificate'),
  contract('Contract'),
  taxPaper('Tax Paper'),
  invoice('Invoice'),
  medicalReport('Medical Report'),
  certificate('Certificate'),
  visa('Visa'),
  rentalContract('Rental Contract'),
  propertyDocument('Property Document'),
  carRegistration('Car Registration'),
  other('Other');

  const DocumentType(this.label);
  final String label;
}

enum CollectionType {
  smart,
  custom,
}

enum ChatSender {
  user,
  assistant,
}

enum NotificationType {
  screenshotAnalyzed,
  reminder,
  expiryAlert,
  weeklyReport,
  aiInsight,
}

enum AuthMethod {
  apple,
  google,
  email,
}

enum SortOrder {
  newest,
  oldest,
  relevance,
  name,
}

enum VaultLockType {
  pin,
  biometric,
  none,
}




