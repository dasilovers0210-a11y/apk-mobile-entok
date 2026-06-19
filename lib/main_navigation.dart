import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/panduan_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 1; // Default langsung membuka halaman Checklist

  // Data Global Kegiatan (State)
  final List<Map<String, dynamic>> _kegiatanList = [
    {
      'title': 'Cacah Pakan',
      'time': '07:00 WITA',
      'isWaktunya': true,
      'isDone': false,
      'icon': Icons.grass_rounded,
      'desc': 'Potong hijauan untuk memudahkan entok mencerna makanan'
    },
    {
      'title': 'Beri Pakan',
      'time': '08:00 WITA',
      'isWaktunya': false,
      'isDone': false,
      'icon': Icons.set_meal_rounded,
      'desc': 'Berikan campuran dedak, jagung giling, dan hijauan'
    },
    {
      'title': 'Keringkan Pakan BSF',
      'time': '12:00 WITA',
      'isWaktunya': false,
      'isDone': false,
      'icon': Icons.wb_sunny_rounded,
      'desc': 'Jemur maggot BSF kering sebagai tambahan protein'
    },
    {
      'title': 'Mengairi Pertanian',
      'time': '15:00 WITA',
      'isWaktunya': false,
      'isDone': false,
      'icon': Icons.water_drop_rounded,
      'desc': 'Alirkan air segar ke petak persawahan/pertanian'
    },
  ];

  double get _calculatedProgress {
    if (_kegiatanList.isEmpty) return 0.0;
    int doneCount = _kegiatanList.where((item) => item['isDone'] == true).length;
    return doneCount / _kegiatanList.length;
  }

  void _updateStatus(int index, bool status) {
    setState(() {
      _kegiatanList[index]['isDone'] = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeScreen(
        kegiatanList: _kegiatanList, 
        progress: _calculatedProgress,
      ),
      ChecklistScreen(
        kegiatanList: _kegiatanList, 
        progress: _calculatedProgress,
        onStatusChanged: _updateStatus,
      ),
      const PanduanScreen(),
    ];

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                Expanded(child: pages[_currentIndex]),
                _buildBottomNavigationBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      // PERBAIKAN: Tinggi disesuaikan (58) & padding atas-bawah diperkecil agar tipis dan rapi
      height: 58, 
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF26D057),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08), 
            blurRadius: 8, 
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_outlined, Icons.home_rounded, 'Home', 0),
          _buildNavItem(Icons.assignment_outlined, Icons.assignment_turned_in_rounded, 'Checklist', 1),
          _buildNavItem(Icons.help_center_outlined, Icons.help_center_rounded, 'Panduan', 2),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData outlineIcon, IconData solidIcon, String label, int index) {
    bool isActive = _currentIndex == index;
    final color = isActive ? const Color(0xFF1B5E20) : Colors.white;
    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      child: Padding(
        // PERBAIKAN: Padding dikecilkan agar komposisi ikon dan tulisan tidak terlalu renggang
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // PERBAIKAN: Ukuran ikon disesuaikan menjadi 22 (seimbang dan proporsional)
            Icon(isActive ? solidIcon : outlineIcon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(
              label, 
              style: TextStyle(
                color: color, 
                fontSize: 10, // Ukuran teks dibuat proporsional (tinggi font seimbang)
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}