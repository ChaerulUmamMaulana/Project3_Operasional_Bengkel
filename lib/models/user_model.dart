class UserModel {
  String id;
  String email;
  String role;
  String nama;

  UserModel({
    required this.id,
    required this.email,
    required this.role,
    required this.nama,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'] ?? '',
      role: map['role'] ?? 'user',
      nama: map['nama'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'role': role,
      'nama': nama,
    };
  }
}
