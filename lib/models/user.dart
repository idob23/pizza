class User {
  final String id;
  final String phone;
  final String? name;
  final int totalOrders;
  final int loyaltyCounter;
  final DateTime createdAt;
  final DateTime? lastLogin;

  User({
    required this.id,
    required this.phone,
    this.name,
    this.totalOrders = 0,
    this.loyaltyCounter = 0,
    required this.createdAt,
    this.lastLogin,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String?,
      totalOrders: json['total_orders'] as int? ?? 0,
      loyaltyCounter: json['loyalty_counter'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastLogin: json['last_login'] != null
          ? DateTime.parse(json['last_login'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone': phone,
      'name': name,
      'total_orders': totalOrders,
      'loyalty_counter': loyaltyCounter,
      'created_at': createdAt.toIso8601String(),
      'last_login': lastLogin?.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? phone,
    String? name,
    int? totalOrders,
    int? loyaltyCounter,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return User(
      id: id ?? this.id,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      totalOrders: totalOrders ?? this.totalOrders,
      loyaltyCounter: loyaltyCounter ?? this.loyaltyCounter,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}
