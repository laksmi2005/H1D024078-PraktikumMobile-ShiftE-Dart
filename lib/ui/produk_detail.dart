import 'package:flutter/material.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/ui/produk_page.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukDetail extends StatefulWidget {
  final Produk? produk;

  const ProdukDetail({super.key, this.produk});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Kode : ${widget.produk!.kodeProduk}',
              style: const TextStyle(fontSize: 20.0),
            ),
            Text(
              'Nama : ${widget.produk!.namaProduk}',
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              'Harga : Rp. ${widget.produk!.hargaProduk}',
              style: const TextStyle(fontSize: 18.0),
            ),
            const SizedBox(height: 16),
            _tombolHapusEdit(),
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProdukForm(produk: widget.produk!),
              ),
            );
          },
          child: const Text('EDIT'),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: confirmHapus,
          child: const Text('DELETE'),
        ),
      ],
    );
  }

  void confirmHapus() {
    final alertDialog = AlertDialog(
      content: const Text('Yakin ingin menghapus data ini?'),
      actions: [
        OutlinedButton(
          onPressed: () async {
            Navigator.pop(context);
            try {
              await ProdukBloc.deleteProduk(id: widget.produk!.id);
              if (!mounted) return;
              await Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProdukPage()),
              );
            } catch (_) {
              if (!mounted) return;
              await showDialog(
                context: context,
                builder: (context) => const WarningDialog(
                  description: 'Hapus data gagal, silahkan coba lagi',
                ),
              );
            }
          },
          child: const Text('Ya'),
        ),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
      ],
    );

    showDialog(builder: (context) => alertDialog, context: context);
  }
}
