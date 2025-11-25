import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/local_service.dart';

class DetailPage extends StatefulWidget {
  final Amiibo amiibo;
  const DetailPage({super.key, required this.amiibo});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final local = LocalService();
  bool isFav = false;

  @override
  void initState() {
    super.initState();
    _checkFav();
  }

  Future<void> _checkFav() async {
    isFav = await local.isFavorite(widget.amiibo);
    setState(() {});
  }

  Future<void> _toggle() async {
    await local.toggleFavorite(widget.amiibo);
    await _checkFav();
  }

  Widget info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        SizedBox(width: 120, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
        const Text(": "),
        Expanded(child: Text(value)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.amiibo;
    return Scaffold(
      appBar: AppBar(
        title: Text(a.name),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Image.network(a.image, height: 200),
          const SizedBox(height: 16),
          info("Nama", a.name),
          info("Game Series", a.gameSeries),
          info("Karakter", a.character),
          info("Amiibo Series", a.amiiboSeries),
          const Divider(),
          info("AU", a.releaseAu),
          info("EU", a.releaseEu),
          info("JP", a.releaseJp),
          info("NA", a.releaseNa),
          const Divider(),
          info("Head", a.head),
          info("Tail", a.tail),
        ]),
      ),
    );
  }
}
