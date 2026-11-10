import 'package:flutter/material.dart';

import '../theme.dart';
import '../model/pembayaran.dart';
import 'pembayaran_detail.dart';
import '../service/pembayaran_service.dart';
import '../service/penghuni_service.dart';
import '../service/kamar_service.dart';
import '../widget/pilihan.dart';
import '../helpers/format.dart';

class PembayaranForm extends StatefulWidget {
  const PembayaranForm({super.key});

  @override
  State<PembayaranForm> createState() => _PembayaranFormState();
}

class _PembayaranFormState extends State<PembayaranForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _periodeCtrl = TextEditingController();
  final _jumlahCtrl = TextEditingController();
  final _statusCtrl = TextEditingController(text: "belum");
  String _metode = "Transfer";

  @override
  void dispose() {
    _namaCtrl.dispose();
    _periodeCtrl.dispose();
    _jumlahCtrl.dispose();
    _statusCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pembayaran")),
      body: SingleChildScrollView(
        child: Panel(
          margin: const EdgeInsets.fromLTRB(18, 14, 18, 26),
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 26),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _fieldNama(),
                const SizedBox(height: 12),
                _fieldPeriode(),
                const SizedBox(height: 12),
                _fieldJumlah(),
                const SizedBox(height: 12),
                _fieldMetode(),
                const SizedBox(height: 12),
                _fieldStatus(),
                const SizedBox(height: 20),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldNama() {
    return PilihNamaPenghuni(
      nilai: _namaCtrl.text,
      onUbah: (value) async {
        setState(() => _namaCtrl.text = value ?? "");
        if (value == null || value.isEmpty) return;
        final semua = await PenghuniService().listData();
        String? nomor;
        for (final p in semua) {
          if (p.nama == value) {
            nomor = p.kamar;
            break;
          }
        }
        if (nomor == null || !mounted) return;
        for (final k in await KamarService().listData()) {
          if (k.nomor == nomor) {
            if (!mounted) return;
            setState(() => _jumlahCtrl.text = k.harga);
            return;
          }
        }
      },
    );
  }

  Widget _fieldPeriode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () =>
                setState(() => _periodeCtrl.text = periodeHariIni()),
            child: const Text("Bulan Ini"),
          ),
        ),
        TextField(
          decoration: const InputDecoration(
            labelText: "Periode",
            hintText: "10/2026",
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FormatPeriode()],
          controller: _periodeCtrl,
        ),
      ],
    );
  }

  Widget _fieldJumlah() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(labelText: "Jumlah"),
          keyboardType: TextInputType.number,
          controller: _jumlahCtrl,
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _jumlahCtrl,
          builder: (context, v, _) => v.text.isEmpty
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.only(top: 6, left: 4),
                  child: Text(
                    "Terbaca: Rp ${ribuan(angkaDari(v.text))}",
                    style: tMeta.copyWith(color: AppColors.subtle),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _fieldMetode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 9),
          child: Text("METODE BAYAR", style: tLabel),
        ),
        DropdownButtonFormField<String>(
          initialValue: _metode,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.account_balance_wallet_rounded),
          ),
          items: const [
            DropdownMenuItem(value: "Tunai", child: Text("Tunai")),
            DropdownMenuItem(value: "Transfer", child: Text("Transfer")),
            DropdownMenuItem(value: "QRIS", child: Text("QRIS")),
            DropdownMenuItem(value: "Lainnya", child: Text("Lainnya")),
          ],
          onChanged: (value) => setState(() => _metode = value ?? "Transfer"),
        ),
      ],
    );
  }

  Widget _fieldStatus() {
    return PilihStatus(
      nilai: _statusCtrl.text,
      onUbah: (value) => setState(() => _statusCtrl.text = value),
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () async {
        final lunas = _statusCtrl.text.toLowerCase() == "lunas";
        Pembayaran pembayaran = Pembayaran(
          namaPenghuni: _namaCtrl.text,
          periode: _periodeCtrl.text,
          jumlah: _jumlahCtrl.text,
          status: _statusCtrl.text,
          metode: _metode,
          tglBayar: lunas ? tglHariIni() : "",
        );
        final value = await PembayaranService().simpan(pembayaran);
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PembayaranDetail(pembayaran: value),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
