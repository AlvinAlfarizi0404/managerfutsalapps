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

  String selectedPosition = 'Anchor';

  final List<String> positions = [
    'Anchor',
    'Flank',
    'Pivot',
    'Kiper',
  ];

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

            // ===== POSISI (DROPDOWN) =====
            DropdownButtonFormField<String>(
              value: selectedPosition,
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
                setState(() {
                  selectedPosition = value!;
                });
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

            const SizedBox(height: 24),

            // ===== SIMPAN =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F6BFF),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  if (nameCtrl.text.isEmpty ||
                      ageCtrl.text.isEmpty ||
                      heightCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Semua field wajib diisi'),
                      ),
                    );
                    return;
                  }

                  final player = Player(
                    name: nameCtrl.text,
                    position: selectedPosition,
                    age: int.parse(ageCtrl.text),
                    height: int.parse(heightCtrl.text),
                  );

                  Navigator.pop(context, player);
                },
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
