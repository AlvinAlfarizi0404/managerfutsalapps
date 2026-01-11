import 'package:flutter/material.dart';
import 'player_model.dart';

class AddPlayerPage extends StatefulWidget {
  const AddPlayerPage({super.key});

  @override
  State<AddPlayerPage> createState() => _AddPlayerPageState();
}

class _AddPlayerPageState extends State<AddPlayerPage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController(); // 🔥 BARU

  String selectedPosition = 'Anchor';

  final List<String> positions = [
    'Anchor',
    'Flank',
    'Pivot',
    'Kiper',
  ];

  @override
  void dispose() {
    nameCtrl.dispose();
    ageCtrl.dispose();
    heightCtrl.dispose();
    phoneCtrl.dispose(); // 🔥 BARU
    super.dispose();
  }

  void _savePlayer() {
    // ===== VALIDASI =====
    if (nameCtrl.text.trim().isEmpty ||
        ageCtrl.text.trim().isEmpty ||
        heightCtrl.text.trim().isEmpty ||
        phoneCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field wajib diisi')),
      );
      return;
    }

    final int? age = int.tryParse(ageCtrl.text);
    final int? height = int.tryParse(heightCtrl.text);

    if (age == null || height == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Umur dan tinggi harus berupa angka')),
      );
      return;
    }

    // ===== BUAT PLAYER =====
    final player = Player(
      name: nameCtrl.text.trim(),
      position: selectedPosition,
      age: age,
      height: height,
      phone: phoneCtrl.text.trim(), // 🔥 WAJIB
    );

    // ===== KIRIM KE HALAMAN SEBELUMNYA =====
    Navigator.pop(context, player);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pemain'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== NAMA =====
            _inputField(
              controller: nameCtrl,
              label: 'Nama Pemain',
              textType: TextInputType.text,
            ),

            // ===== POSISI =====
            DropdownButtonFormField<String>(
              initialValue: selectedPosition,
              decoration: const InputDecoration(
                labelText: 'Posisi',
                border: OutlineInputBorder(),
              ),
              items: positions
                  .map(
                    (pos) => DropdownMenuItem(
                      value: pos,
                      child: Text(pos),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedPosition = value;
                  });
                }
              },
            ),

            const SizedBox(height: 12),

            // ===== UMUR =====
            _inputField(
              controller: ageCtrl,
              label: 'Umur',
              textType: TextInputType.number,
            ),

            // ===== TINGGI BADAN =====
            _inputField(
              controller: heightCtrl,
              label: 'Tinggi Badan (cm)',
              textType: TextInputType.number,
            ),

            // ===== NOMOR WHATSAPP =====
            _inputField(
              controller: phoneCtrl,
              label: 'Nomor WhatsApp',
              textType: TextInputType.phone,
            ),

            const SizedBox(height: 24),

            // ===== SIMPAN =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F6BFF),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _savePlayer,
                child: const Text(
                  'SIMPAN',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== INPUT FIELD =====
  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required TextInputType textType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: textType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
