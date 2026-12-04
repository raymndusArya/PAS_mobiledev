import 'package:flutter/material.dart';

class PromoCodeField extends StatefulWidget {
  final String? kodeAktif;
  final String? deskripsiAktif;

  /// Mengembalikan pesan error, atau `null` jika kode berhasil diterapkan.
  final String? Function(String kode) onApply;
  final VoidCallback onRemove;

  const PromoCodeField({
    super.key,
    required this.kodeAktif,
    required this.onApply,
    required this.onRemove,
    this.deskripsiAktif,
  });

  @override
  State<PromoCodeField> createState() => _PromoCodeFieldState();
}

class _PromoCodeFieldState extends State<PromoCodeField> {
  final TextEditingController _kodeController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _kodeController.dispose();
    super.dispose();
  }

  void _terapkan() {
    final kode = _kodeController.text.trim();

    if (kode.isEmpty) {
      setState(() => _error = 'Masukkan kode promo.');
      return;
    }

    final pesan = widget.onApply(kode);

    if (pesan != null) {
      setState(() => _error = pesan);
      return;
    }

    setState(() => _error = null);
    _kodeController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: widget.kodeAktif == null ? _buildForm() : _buildAktif(),
    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.confirmation_number_outlined,
              color: Colors.white70,
              size: 20,
            ),
            const SizedBox(width: 8),
            const Text(
              'Kode Promo',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _kodeController,
                textCapitalization: TextCapitalization.characters,
                style: const TextStyle(color: Colors.white),
                onSubmitted: (_) => _terapkan(),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Contoh: HEMAT10',
                  hintStyle: const TextStyle(color: Colors.white38),
                  errorText: _error,
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _terapkan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 13, 150, 255),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Terapkan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAktif() {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Colors.greenAccent, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.kodeAktif!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (widget.deskripsiAktif != null)
                Text(
                  widget.deskripsiAktif!,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Hapus promo',
          onPressed: widget.onRemove,
          icon: const Icon(Icons.close, color: Colors.white54, size: 18),
        ),
      ],
    );
  }
}
