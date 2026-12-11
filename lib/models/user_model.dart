class UserModel {
  final int id;
  final String nama;
  final String email;
  final String noHp;
  final String role; // 'pemesan' | 'admin'
  final String token;

  UserModel({
    required this.id,
    required this.nama,
    required this.email,
    required this.noHp,
    required this.role,
    this.token = '',
  });

  bool get isAdmin => role == 'admin';

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
    id: int.parse(j['id'].toString()),
    nama: j['nama'] ?? '',
    email: j['email'] ?? '',
    noHp: j['no_hp'] ?? '',
    role: j['role'] ?? 'pemesan',
    token: j['token']?.toString() ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'email': email,
    'no_hp': noHp,
    'role': role,
    'token': token,
  };
}
