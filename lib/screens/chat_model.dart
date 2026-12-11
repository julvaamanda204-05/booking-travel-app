int _i(dynamic v) => v == null ? 0 : int.tryParse(v.toString()) ?? 0;
String _s(dynamic v) => v?.toString() ?? '';

class ChatMessage {
  final int id;
  final String pengirim; // 'pemesan' | 'admin'
  final String pesan;
  final String createdAt;

  const ChatMessage({
    required this.id,
    required this.pengirim,
    required this.pesan,
    required this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> j) => ChatMessage(
        id: _i(j['id']),
        pengirim: _s(j['pengirim']),
        pesan: _s(j['pesan']),
        createdAt: _s(j['created_at']),
      );

  /// 'YYYY-MM-DD HH:MM:SS' -> 'HH:MM'
  String get jam => createdAt.length >= 16 ? createdAt.substring(11, 16) : '';
}

class ChatConversation {
  final int userId;
  final String nama;
  final String email;
  final String pesanTerakhir;
  final String waktuTerakhir;
  final int belumDibaca;
  final bool perluAdmin;

  const ChatConversation({
    required this.userId,
    required this.nama,
    required this.email,
    required this.pesanTerakhir,
    required this.waktuTerakhir,
    required this.belumDibaca,
    this.perluAdmin = false,
  });

  factory ChatConversation.fromJson(Map<String, dynamic> j) => ChatConversation(
        userId: _i(j['user_id']),
        nama: _s(j['nama']),
        email: _s(j['email']),
        pesanTerakhir: _s(j['pesan_terakhir']),
        waktuTerakhir: _s(j['waktu_terakhir']),
        belumDibaca: _i(j['belum_dibaca']),
        perluAdmin: _i(j['perlu_admin']) > 0,
      );

  String get jam => waktuTerakhir.length >= 16 ? waktuTerakhir.substring(11, 16) : '';
}
