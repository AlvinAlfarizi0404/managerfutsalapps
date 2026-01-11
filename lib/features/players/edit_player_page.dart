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
  late TextEditingController ageCtrl;
  late TextEditingController heightCtrl;
  late TextEditingController phoneCtrl;

  String selectedPosition = 'Anchor';

  final List<String> positions = [
    'Anchor',
    'Flank',
    'Pivot',
    'Kiper',
  ];

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.player.name);
    ageCtrl = TextEditingController(text: widget.player.age.toString());
    heightCtrl = TextEditingController(text: widget.player.height.toString());
    phoneCtrl = TextEditingController(text: widget.player.phone);
    selectedPosition = widget.player.position;
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    ageCtrl.dispose();
    heightCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }

  void _updatePlayer() {
    final updatedPlayer = Player(
      name: nameCtrl.text.trim(),
      position: selectedPosition,
      age: int.parse(ageCtrl.text),
      height: int.parse(heightCtrl.text),
      phone: phoneCtrl.text.trim(),
    );

    Navigator.pop(context, updatedPlayer);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Pemain'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
      ),

      // 🔥 FIX OVERFLOW TOTAL
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            children: [
              _inputField(
                controller: nameCtrl,
                label: 'Nama Pemain',
                type: TextInputType.text,
              ),

              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: selectedPosition,
                decoration: const InputDecoration(
                  labelText: 'Posisi',
                  border: OutlineInputBorder(),
                ),
                items: positions
                    .map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(p),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setState(() => selectedPosition = val);
                  }
                },
              ),

              const SizedBox(height: 12),

              _inputField(
                controller: ageCtrl,
                label: 'Umur',
                type: TextInputType.number,
              ),

              const SizedBox(height: 12),

              _inputField(
                controller: heightCtrl,
                label: 'Tinggi Badan (cm)',
                type: TextInputType.number,
              ),

              const SizedBox(height: 12),

              _inputField(
                controller: phoneCtrl,
                label: 'Nomor WhatsApp',
                type: TextInputType.phone,
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _updatePlayer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2F6BFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'UPDATE PEMAIN',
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
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required TextInputType type,
  }) {
    return TextField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
