import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/api_service.dart';
import '../services/local_service.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final api = ApiService();
  final local = LocalService();
  late Future<List<Amiibo>> futureAmiibo;
  List<Amiibo> favorites = [];

  @override
  void initState() {
    super.initState();
    futureAmiibo = api.fetchAllAmiibo();
    _loadFav();
  }

  Future<void> _loadFav() async {
    favorites = await local.getFavorites();
    setState(() {});
  }

  bool _isFav(Amiibo a) => favorites.any((f) => f.head == a.head && f.tail == a.tail);

  void _toggleFav(Amiibo a) async {
    final bool before = _isFav(a); 

    await local.toggleFavorite(a);  
    await _loadFav();               

    final bool after = _isFav(a); 

    if (before != after && after == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${a.name} ditambahkan ke Favorit")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nintendo Amiibo"), centerTitle: true),
      body: FutureBuilder<List<Amiibo>>(
        future: futureAmiibo,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final a = list[i];
              return Card(
                child: ListTile(
                  leading: Image.network(a.image, width: 50),
                  title: Text(a.name),
                  subtitle: Text(a.gameSeries), 
                  trailing: IconButton(
                    icon: Icon(
                      _isFav(a) ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () => _toggleFav(a),
                  ),
                  onTap: () async {
                    await Navigator.push(context, 
                      MaterialPageRoute(builder: (_) => DetailPage(amiibo: a))
                    );
                    await _loadFav(); 
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
