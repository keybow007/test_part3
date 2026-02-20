class User {
  final int id;
  final String name;
  final String username;
  final String email;

  //<editor-fold desc="Data Methods">
  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          (other is User &&
              runtimeType == other.runtimeType &&
              id == other.id &&
              name == other.name &&
              username == other.username &&
              email == other.email);

  @override
  int get hashCode =>
      id.hashCode ^ name.hashCode ^ username.hashCode ^ email.hashCode;

  @override
  String toString() {
    return 'User{' +
        ' id: $id,' +
        ' name: $name,' +
        ' username: $username,' +
        ' email: $email,' +
        '}';
  }

  User copyWith({
    int? id,
    String? name,
    String? username,
    String? email,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'username': this.username,
      'email': this.email,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int,
      name: map['name'] as String,
      username: map['username'] as String,
      email: map['email'] as String,
    );
  }


//</editor-fold>
}