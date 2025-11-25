import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/local_service.dart';
import 'detail_page.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  final local = LocalService();
  List<Amiibo> list = [];

  Future<void> load() async {
    list = await local.getFavorites();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Amiibo"),
        centerTitle: true, 
      ),
      body: list.isEmpty
          ? const Center(child: Text("Belum ada favorit"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              itemBuilder: (c, i) {
                final a = list[i];
                return Dismissible(
                  key: Key(a.head + a.tail),
                  background: Container(color: Colors.red),
                  onDismissed: (_) async {
                    await local.toggleFavorite(a); 
                    await load();                  
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${a.name} dihapus")));
                  },
                  child: Card(
                    child: ListTile(
                      leading: Image.network(a.image, width: 50),
                      title: Text(a.name),
                      subtitle: Text(a.gameSeries),
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(amiibo: a)));
                        await load();  // FIX
                      },
                    ),
                  ),
                );
              }),
    );
  }
}
