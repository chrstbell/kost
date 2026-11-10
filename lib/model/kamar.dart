class Kamar {
  String? id;
  String nomor;
  String jenis;
  String harga;
  String status;
  String lantai;
  String fasilitas;

  Kamar({
    this.id,
    required this.nomor,
    required this.jenis,
    required this.harga,
    required this.status,
    this.lantai = "",
    this.fasilitas = "",
  });

  factory Kamar.fromJson(Map<String, dynamic> json) => Kamar(
    id: json['id']?.toString(),
    nomor: json['nomor'],
    jenis: json['jenis'],
    harga: json['harga'],
    status: json['status'],
    lantai: json['lantai'] ?? "",
    fasilitas: json['fasilitas'] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "nomor": nomor,
    "jenis": jenis,
    "harga": harga,
    "status": status,
    "lantai": lantai,
    "fasilitas": fasilitas,
  };
}
