import 'package:flutter/material.dart';

import '../services/user_service.dart';

/// Kartu sapaan di beranda. Ketuk untuk mengisi atau mengubah nama.
class UserGreeting extends StatelessWidget {
  const UserGreeting({super.key});

  Future<void> _ubahNama(BuildContext context) async {
    final hasil = await showDialog<String>(
      context: context,
      builder: (_) => _NamaDialog(namaAwal: UserService.nama.value),
    );
    if (hasil != null) await UserService.simpan(hasil);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: UserService.nama,
      builder: (context, nama, _) {
        return Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(nama.isEmpty ? 'Halo!' : 'Halo, $nama!'),
            subtitle: Text(
              nama.isEmpty ? 'Ketuk untuk mengisi nama' : 'Mau makan apa hari ini?',
            ),
            trailing: const Icon(Icons.edit_outlined),
            onTap: () => _ubahNama(context),
          ),
        );
      },
    );
  }
}

class _NamaDialog extends StatefulWidget {
  const _NamaDialog({required this.namaAwal});

  final String namaAwal;

  @override
  State<_NamaDialog> createState() => _NamaDialogState();
}

class _NamaDialogState extends State<_NamaDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.namaAwal);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _simpan() => Navigator.pop(context, _controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nama Anda'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 30,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(hintText: 'Masukkan nama'),
        onSubmitted: (_) => _simpan(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _simpan, child: const Text('Simpan')),
      ],
    );
  }
}
