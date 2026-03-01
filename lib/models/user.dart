class User {
  final int? id;
  final String username;
  final String email;
  final String passwordHash;
  final String firstName;
  final String lastName;
  final DateTime createdAt;
  final int totalXP;
  final int streak;
  final int level;
  final String avatar;

  User({
    this.id,
    required this.username,
    required this.email,
    required this.passwordHash,
    required this.firstName,
    required this.lastName,
    required this.createdAt,
    this.totalXP = 0,
    this.streak = 0,
    this.level = 1,
    this.avatar = '👤',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'password_hash': passwordHash,
      'first_name': firstName,
      'last_name': lastName,
      'created_at': createdAt.toIso8601String(),
      'total_xp': totalXP,
      'streak': streak,
      'level': level,
      'avatar': avatar,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id']?.toInt(),
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      passwordHash: map['password_hash'] ?? '',
      firstName: map['first_name'] ?? '',
      lastName: map['last_name'] ?? '',
      createdAt: DateTime.parse(map['created_at']),
      totalXP: map['total_xp']?.toInt() ?? 0,
      streak: map['streak']?.toInt() ?? 0,
      level: map['level']?.toInt() ?? 1,
      avatar: map['avatar'] ?? '👤',
    );
  }

  User copyWith({
    int? id,
    String? username,
    String? email,
    String? passwordHash,
    String? firstName,
    String? lastName,
    DateTime? createdAt,
    int? totalXP,
    int? streak,
    int? level,
    String? avatar,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      createdAt: createdAt ?? this.createdAt,
      totalXP: totalXP ?? this.totalXP,
      streak: streak ?? this.streak,
      level: level ?? this.level,
      avatar: avatar ?? this.avatar,
    );
  }

  String get fullName => '$firstName $lastName';
  
  int get xpToNextLevel {
    return level * 100;
  }
  
  double get progressToNextLevel {
    return totalXP / xpToNextLevel;
  }
}
