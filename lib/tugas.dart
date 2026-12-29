class Tugas {
  final String id, judul, deskripsi, fotoPath, lokasi;
  final bool selesai;

  Tugas({
    this.id = '',
    required this.judul,
    required this.deskripsi,
    this.selesai = false,
    this.fotoPath = '',
    this.lokasi = '',
  });

  Tugas copyWith({String? id, bool? selesai}) => Tugas(
    id: id ?? this.id,
    judul: judul,
    deskripsi: deskripsi,
    selesai: selesai ?? this.selesai,
    fotoPath: fotoPath,
    lokasi: lokasi,
  );

  factory Tugas.fromJson(Map<String, dynamic> j) => Tugas(
    id: j['id'].toString(),
    judul: j['judul'] ?? '',
    deskripsi: j['deskripsi'] ?? '',
    selesai: j['selesai'] ?? false,
    fotoPath: j['fotoPath'] ?? '',
    lokasi: j['lokasi'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'judul': judul,
    'deskripsi': deskripsi,
    'selesai': selesai,
    'fotoPath': fotoPath,
    'lokasi': lokasi,
  };
}
