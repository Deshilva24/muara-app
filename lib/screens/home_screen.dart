import 'package:flutter/material.dart';
import 'login.dart';    
import 'register.dart'; 

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1A568C),
        useMaterial3: true,
        fontFamily: 'Sans-Serif',
      ),
      home: const MainNavigation(),
    );
  }
}

// NAVIGASI UTAMA 
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Center(child: Text('Jelajah')),
    const Center(child: Text('Tersimpan')),
    const Center(child: Text('Profil')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF1A568C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Jelajah'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Tersimpan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// HOME SCREEN 
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(initialPage: 0); 
  int _activePage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Kelola Usahamu",
      "desc": "perluas jaringan serta koneksi bisnismu dan temukan pelanggan yang benar benar membutuhkan produkmu.",
      "image": "assets/gambar_1.jpg"
    },
    {
      "title": "Temukan Pelangganmu!",
      "desc": "Bangun kolaborasi bersama mitra terpercaya dari berbagai bidang UMKM",
      "image": "assets/gambar_2.png"
    },
    {
      "title": "Lebih Dekat Dengan Pelanggan!",
      "desc": "Jalin komunikasi langsung dengan pelanggan dan bangun hubungan yang lebih hangat, terpercaya serta loyal.",
      "image": "assets/gambar_3.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (int page) => setState(() => _activePage = page),
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        Image.asset(_onboardingData[index]['image']!, height: 280, fit: BoxFit.contain),
                        const SizedBox(height: 40),
                        Text(
                          _onboardingData[index]['title']!,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          _onboardingData[index]['desc']!,
                          style: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
                          textAlign: TextAlign.center,
                        ),
                        const Spacer(),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_onboardingData.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _activePage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _activePage == index ? const Color(0xFF5D6BFF) : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 30.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const RegisterScreen())
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5D6BFF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Daftar Sekarang', 
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (context) => const LoginScreen())
                    ),
                    child: const Text(
                      'Masuk', 
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF5D6BFF))
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}