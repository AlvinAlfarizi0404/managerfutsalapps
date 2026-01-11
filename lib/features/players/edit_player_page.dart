import 'package:flutter/material.dart';
import 'player_model.dart';

class EditPlayerPage extends StatefulWidget {
  final Player player;

  const EditPlayerPage({super.key, required this.player});

  @override
  State<EditPlayerPage> createState() => _EditPlayerPageState();
}

class _EditPlayerPageState extends State<EditPlayerPage> {
  late TextEditingController nameCtrl;
  late TextEditingController positionCtrl;
  late TextEditingController ageCtrl;
  late TextEditingController heightCtrl;

  @override
  void initState() {
    super.initState();

    // ✅ ISI DATA LAMA KE FORM
    nameCtrl = TextEditingController(text: widget.player.name);
    positionCtrl = TextEditingController(text: widget.player.position);
    ageCtrl =
        TextEditingController(text: widget.player.age.toString());
    heightCtrl =
        TextEditingController(text: widget.player.height.toString());
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    positionCtrl.dispose();
    ageCtrl.dispose();
    heightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Pemain'),
        backgroundColor: const Color(0xFF2F6BFF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _input(nameCtrl, 'Nama Pemain'),
            _input(positionCtrl, 'Posisi'),
            _input(ageCtrl, 'Umur', number: true),
            _input(heightCtrl, 'Tinggi Badan (cm)', number: true),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // ✅ KIRIM DATA BARU KE HALAMAN SEBELUMNYA
                  final updatedPlayer = Player(
                    name: nameCtrl.text,
                    position: positionCtrl.text,
                    age: int.parse(ageCtrl.text),
                    height: int.parse(heightCtrl.text),
                  );

                  Navigator.pop(context, updatedPlayer);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F6BFF),
                  padding:
                      const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'UPDATE',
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
  Widget _input(
    TextEditingController controller,
    String hint, {
    bool number = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType:
            number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
