class Pembayaran {
  String? id;
  String namaPenghuni;
  String periode;
  String jumlah;
  String status;
  String metode;
  String tglBayar;

  Pembayaran({
    this.id,
    required this.namaPenghuni,
    required this.periode,
    required this.jumlah,
    required this.status,
    this.metode = "",
    this.tglBayar = "",
  });

  factory Pembayaran.fromJson(Map<String, dynamic> json) => Pembayaran(
    id: json['id']?.toString(),
    namaPenghuni: json['nama_penghuni'],
    periode: json['periode'],
    jumlah: json['jumlah'],
    status: json['status'],
    metode: json['metode'] ?? "",
    tglBayar: json['tgl_bayar'] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "nama_penghuni": namaPenghuni,
    "periode": periode,
    "jumlah": jumlah,
    "status": status,
    "metode": metode,
    "tgl_bayar": tglBayar,
  };
}
