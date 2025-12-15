class User {
  final String? name; 
  final String email;
  final String? phone; 

  User({
    this.name,
    required this.email,
    this.phone, 
  });

  User copyWith({
    String? name,
    String? email,
    String? phone,
  }) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
}