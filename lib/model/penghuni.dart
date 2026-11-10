class Penghuni {
  String? id;
  String nama;
  String noHp;
  String kamar;
  String tglMasuk;

  Penghuni({
    this.id,
    required this.nama,
    required this.noHp,
    required this.kamar,
    required this.tglMasuk,
  });

  factory Penghuni.fromJson(Map<String, dynamic> json) => Penghuni(
    id: json['id']?.toString(),
    nama: json['nama'],
    noHp: json['no_hp'],
    kamar: json['kamar'],
    tglMasuk: json['tgl_masuk'],
  );

  Map<String, dynamic> toJson() => {
    "nama": nama,
    "no_hp": noHp,
    "kamar": kamar,
    "tgl_masuk": tglMasuk,
  };
}
