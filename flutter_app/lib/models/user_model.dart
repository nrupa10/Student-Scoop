class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? rollNumber;
  final String? staffId;
  final String department;
  final String token;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.rollNumber,
    this.staffId,
    required this.department,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      rollNumber: json['rollNumber'],
      staffId: json['staffId'],
      department: json['department'] ?? '',
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'rollNumber': rollNumber,
      'staffId': staffId,
      'department': department,
      'token': token,
    };
  }

  // For registration, we need a different method that includes password
  Map<String, dynamic> toRegistrationJson(String password) {
    return {
      'name': name,
      'email': email,
      'role': role,
      'rollNumber': rollNumber,
      'staffId': staffId,
      'department': department,
      'password': password,
    };
  }
}