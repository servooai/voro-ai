class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String plan;
  final int storageUsed;
  final int storageLimit;
  final DateTime createdAt;
  final DateTime? lastSyncAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.plan = 'free',
    this.storageUsed = 0,
    this.storageLimit = 5368709120,
    required this.createdAt,
    this.lastSyncAt,
  });

  bool get isPremium => plan == 'premium';

  double get storagePercentage =>
      storageLimit > 0 ? storageUsed / storageLimit : 0.0;

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? plan,
    int? storageUsed,
    int? storageLimit,
    DateTime? createdAt,
    DateTime? lastSyncAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      plan: plan ?? this.plan,
      storageUsed: storageUsed ?? this.storageUsed,
      storageLimit: storageLimit ?? this.storageLimit,
      createdAt: createdAt ?? this.createdAt,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    );
  }
}




