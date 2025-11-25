import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/home_page.dart';
import 'pages/favorite_page.dart';

void main() {
  runApp(const AmiiboApp());
}

class AmiiboApp extends StatefulWidget {
  const AmiiboApp({super.key});

  @override
  State<AmiiboApp> createState() => _AmiiboAppState();
}

class _AmiiboAppState extends State<AmiiboApp> {
  int selectedIndex = 0;
  final pages = const [HomePage(), FavoritePage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nintendo Amiibo',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        useMaterial3: false,
        textTheme: GoogleFonts.poppinsTextTheme(), 
      ),
      home: Scaffold(
        body: SafeArea(child: pages[selectedIndex]),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (i) => setState(() => selectedIndex = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
          ],
        ),
      ),
    );
  }
}
