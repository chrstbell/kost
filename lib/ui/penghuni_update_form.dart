import 'package:flutter/material.dart';

import '../theme.dart';
import '../model/penghuni.dart';
import 'penghuni_detail.dart';
import '../service/penghuni_service.dart';
import '../widget/pilihan.dart';
import '../helpers/format.dart';

class PenghuniUpdateForm extends StatefulWidget {
  final Penghuni penghuni;

  const PenghuniUpdateForm({super.key, required this.penghuni});

  @override
  State<PenghuniUpdateForm> createState() => _PenghuniUpdateFormState();
}

class _PenghuniUpdateFormState extends State<PenghuniUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _noHpCtrl = TextEditingController();
  final _kamarCtrl = TextEditingController();
  final _tglMasukCtrl = TextEditingController();

  Future<Penghuni> getData() async {
    Penghuni data = await PenghuniService().getById(
      widget.penghuni.id.toString(),
    );
    if (!mounted) return data;
    setState(() {
      _namaCtrl.text = data.nama;
      _noHpCtrl.text = data.noHp;
      _kamarCtrl.text = data.kamar;
      _tglMasukCtrl.text = data.tglMasuk;
    });
    return data;
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _noHpCtrl.dispose();
    _kamarCtrl.dispose();
    _tglMasukCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Penghuni")),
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
                _fieldNoHp(),
                const SizedBox(height: 12),
                _fieldKamar(),
                const SizedBox(height: 12),
                _fieldTglMasuk(),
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
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Lengkap"),
      controller: _namaCtrl,
    );
  }

  Widget _fieldNoHp() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nomor WhatsApp / HP"),
      keyboardType: TextInputType.phone,
      controller: _noHpCtrl,
    );
  }

  Widget _fieldKamar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PilihKamar(
          nilai: _kamarCtrl.text,
          onUbah: (value) => setState(() => _kamarCtrl.text = value ?? ""),
        ),
        const SizedBox(height: 7),
        const Text(
          "Status kamar otomatis berubah menjadi Terisi saat disimpan.",
          style: TextStyle(fontSize: 11.5, color: AppColors.brand),
        ),
      ],
    );
  }

  Widget _fieldTglMasuk() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => setState(() => _tglMasukCtrl.text = tglHariIni()),
            child: const Text("Hari ini"),
          ),
        ),
        TextField(
          decoration: const InputDecoration(
            labelText: "Tgl Masuk",
            hintText: "05/10/2026",
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FormatTanggal()],
          controller: _tglMasukCtrl,
        ),
      ],
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () async {
        final nav = Navigator.of(context);
        Penghuni penghuni = Penghuni(
          nama: _namaCtrl.text,
          noHp: _noHpCtrl.text,
          kamar: _kamarCtrl.text,
          tglMasuk: _tglMasukCtrl.text,
        );
        String id = widget.penghuni.id.toString();
        final value = await PenghuniService().ubah(penghuni, id);
        await PenghuniService().sinkronKamar(_kamarCtrl.text);
        if (widget.penghuni.kamar != _kamarCtrl.text) {
          await PenghuniService().sinkronKamar(widget.penghuni.kamar);
        }
        if (!mounted) return;
        nav.pop();
        nav.pushReplacement(
          MaterialPageRoute(
            builder: (context) => PenghuniDetail(penghuni: value),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
