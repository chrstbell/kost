import 'package:flutter/material.dart';

import '../theme.dart';
import '../model/kamar.dart';
import 'kamar_detail.dart';
import '../service/kamar_service.dart';
import '../widget/pilihan.dart';
import '../helpers/format.dart';

class KamarUpdateForm extends StatefulWidget {
  final Kamar kamar;

  const KamarUpdateForm({super.key, required this.kamar});

  @override
  State<KamarUpdateForm> createState() => _KamarUpdateFormState();
}

class _KamarUpdateFormState extends State<KamarUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomorCtrl = TextEditingController();
  final _jenisCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();
  final _lantaiCtrl = TextEditingController();
  final _fasilitasCtrl = TextEditingController();
  String _status = "Kosong";

  Future<Kamar> getData() async {
    Kamar data = await KamarService().getById(widget.kamar.id.toString());
    if (!mounted) return data;
    setState(() {
      _nomorCtrl.text = data.nomor;
      _jenisCtrl.text = data.jenis;
      _hargaCtrl.text = data.harga;
      _lantaiCtrl.text = data.lantai;
      _fasilitasCtrl.text = data.fasilitas;
      _status = data.status.toLowerCase() == "terisi" ? "Terisi" : "Kosong";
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
    _nomorCtrl.dispose();
    _jenisCtrl.dispose();
    _hargaCtrl.dispose();
    _lantaiCtrl.dispose();
    _fasilitasCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Kamar")),
      body: SingleChildScrollView(
        child: Panel(
          margin: const EdgeInsets.fromLTRB(18, 14, 18, 26),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _fieldNomor(),
                const SizedBox(height: 10),
                _fieldJenis(),
                const SizedBox(height: 10),
                _fieldHarga(),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _fieldLantai()),
                    const SizedBox(width: 10),
                    Expanded(child: _fieldFasilitas()),
                  ],
                ),
                const SizedBox(height: 10),
                _fieldStatus(),
                const SizedBox(height: 16),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldNomor() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nomor"),
      controller: _nomorCtrl,
    );
  }

  Widget _fieldJenis() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(labelText: "Jenis"),
          controller: _jenisCtrl,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final tipe in const ["Standard", "Deluxe", "VIP"])
              ActionChip(
                label: Text(tipe),
                onPressed: () => setState(() => _jenisCtrl.text = tipe),
              ),
          ],
        ),
      ],
    );
  }

  Widget _fieldHarga() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(labelText: "Harga"),
          keyboardType: TextInputType.number,
          controller: _hargaCtrl,
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _hargaCtrl,
          builder: (context, v, _) => v.text.isEmpty
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.only(top: 6, left: 4),
                  child: Text(
                    "Terbaca: Rp ${ribuan(angkaDari(v.text))} / bulan",
                    style: tMeta.copyWith(color: AppColors.subtle),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _fieldLantai() {
    return TextField(
      decoration: const InputDecoration(labelText: "Lantai"),
      keyboardType: TextInputType.number,
      controller: _lantaiCtrl,
    );
  }

  Widget _fieldFasilitas() {
    return TextField(
      decoration: const InputDecoration(
        labelText: "Fasilitas",
        hintText: "Kasur, Lemari, WiFi",
      ),
      controller: _fasilitasCtrl,
    );
  }

  Widget _fieldStatus() {
    return PilihStatus(
      nilai: _status,
      onUbah: (value) => setState(() => _status = value),
      opsi: opsiStatusKamar,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () async {
        final nav = Navigator.of(context);
        Kamar kamar = Kamar(
          nomor: _nomorCtrl.text,
          jenis: _jenisCtrl.text,
          harga: _hargaCtrl.text,
          status: _status,
          lantai: _lantaiCtrl.text,
          fasilitas: _fasilitasCtrl.text,
        );
        String id = widget.kamar.id.toString();
        final value = await KamarService().ubah(kamar, id);
        if (!mounted) return;
        nav.pop();
        nav.pushReplacement(
          MaterialPageRoute(builder: (context) => KamarDetail(kamar: value)),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
