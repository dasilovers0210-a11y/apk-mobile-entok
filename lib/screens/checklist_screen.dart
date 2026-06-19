import 'package:flutter/material.dart';

class ChecklistScreen extends StatefulWidget {
  final List<Map<String, dynamic>> kegiatanList;
  final double progress;
  final Function(int, bool) onStatusChanged;

  const ChecklistScreen({
    super.key,
    required this.kegiatanList,
    required this.progress,
    required this.onStatusChanged,
  });

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  int? _selectedChecklistIndex;

  @override
  Widget build(BuildContext context) {
    int totalSelesai = widget.kegiatanList.where((item) => item['isDone'] == true).length;
    int totalKegiatan = widget.kegiatanList.length;
    int progressPercent = (widget.progress * 100).toInt();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), 
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _buildProgressCard(progressPercent, totalSelesai, totalKegiatan),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildTimelineItem(index),
                      childCount: widget.kegiatanList.length,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildTipsBox(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF26D057),
      padding: EdgeInsets.fromLTRB(
        20, 
        MediaQuery.of(context).padding.top + 16, 
        20, 
        20,
      ), 
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFFF5722),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.face_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Checklist Kegiatan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Kamis, 02 Juni 2026',
                  style: TextStyle(
                    color: Color(0xCCFFFFFF),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 32,
            height: 32,
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.notifications_active_rounded, color: Colors.white, size: 22),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard(int progressPercent, int totalSelesai, int totalKegiatan) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06), 
              blurRadius: 12, 
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 74,
                  height: 74,
                  child: CircularProgressIndicator(
                    value: widget.progress,
                    backgroundColor: const Color(0xFFE8F5E9),
                    valueColor: AlwaysStoppedAnimation<Color>(_getProgressColor(progressPercent)),
                    strokeWidth: 8,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text(
                  '$progressPercent%',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Progress Hari ini', 
                    style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$totalSelesai/$totalKegiatan kegiatan sudah selesai',
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.bold, 
                      color: _getProgressColor(progressPercent),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.check_circle, size: 16, color: Color(0xFF26D057)),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Semangat! Melakukan kegiatan hari ini',
                          style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(int index) {
    final item = widget.kegiatanList[index];
    final bool isDone = item['isDone'] ?? false;
    
    bool isWaktunya = false;
    if (!isDone) {
      if (index == 0) {
        isWaktunya = true;
      } else {
        final prevItem = widget.kegiatanList[index - 1];
        if (prevItem['isDone'] == true) {
          isWaktunya = true;
        }
      }
    }

    bool isSelected = _selectedChecklistIndex == index;

    Color statusColor = isDone 
        ? const Color(0xFF26D057) 
        : (isWaktunya ? const Color(0xFFC79121) : const Color(0xFF757575));
    IconData statusIcon = isDone ? Icons.check_circle_rounded : Icons.access_time_rounded;

    Color lineLinkColor = const Color(0xFF757575); 
    if (isDone) {
      if (index + 1 < widget.kegiatanList.length) {
        final nextItem = widget.kegiatanList[index + 1];
        lineLinkColor = (nextItem['isDone'] == true) ? const Color(0xFF26D057) : const Color(0xFFC79121);
      } else {
        lineLinkColor = const Color(0xFF26D057);
      }
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bagian Garis Timeline Kiri
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isDone ? const Color(0xFFE8F5E9) : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: statusColor, width: 2),
                ),
                child: Icon(statusIcon, color: statusColor, size: 18),
              ),
              Expanded(
                child: index != widget.kegiatanList.length - 1
                    ? Container(width: 2, color: lineLinkColor) 
                    : const SizedBox(height: 16),
              ),
            ],
          ),
          const SizedBox(width: 12),
          // Bagian Konten Card Kanan
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16), // Jarak antar item timeline
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedChecklistIndex = isSelected ? null : index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDone ? const Color(0xFFC8E6C9) : const Color(0xFFC2F8C4),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF26D057) : Colors.transparent, 
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Informasi Utama Kegiatan
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(color: Colors.white60, shape: BoxShape.circle),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: item['imageUrl'] != null
                                  ? Image.network(item['imageUrl'], fit: BoxFit.cover)
                                  : Icon(item['icon'] ?? Icons.assignment, color: const Color(0xFF1B5E20), size: 20),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] ?? '', 
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F3E11)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item['time'] ?? '', 
                                  style: const TextStyle(fontSize: 12, color: Color(0xFF2E5A30)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          // Label Status (Selesai/Waktunya/Belum)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isDone 
                                  ? const Color(0xFF26D057) 
                                  : (isWaktunya ? const Color(0xFFC79121) : const Color(0xFF757575)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              isDone ? 'Selesai' : (isWaktunya ? 'Waktunya' : 'Belum Waktunya'),
                              style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Checkbox Lingkaran Kanan Atas
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: isDone ? const Color(0xFF26D057) : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFF2E7D32), width: 2),
                            ),
                            child: isDone ? const Icon(Icons.check, color: Colors.white, size: 12) : null,
                          )
                        ],
                      ),
                      
                      // FIXED: Komposisi Pakan sekarang berada di DALAM Card (Khusus Index 1 / Beri Pakan)
                      if (index == 1) ...[
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0x33000000), // Background semi-transparan agar menyatu halus dengan warna card dasar
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Komposisi pakan hari ini', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F3E11))),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(6)),
                                    child: const Text('Untuk 50 ekor entok', style: TextStyle(color: Colors.white, fontSize: 9)),
                                  )
                                ],
                              ),
                              const SizedBox(height: 8),
                              _pakanRow('🌽 Jagung Giling', '4 Kg'),
                              _pakanRow('🌾 Dedak Halus', '4 Kg'),
                              _pakanRow('🌿 Hijauan Cacah', '2 Kg'),
                              _pakanRow('🐛 BSF Kering', '1 Kg'),
                              const Divider(color: Colors.black12, height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total Pakan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F3E11))),
                                  Text(':   11 Kg', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey.shade900)),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],

                      // Button Aksi jika Card di-tap (Expanded)
                      if (isSelected && !isDone) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF1B5E20),
                              elevation: 0,
                              side: const BorderSide(color: Colors.black12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                            onPressed: () {
                              widget.onStatusChanged(index, true);
                              setState(() => _selectedChecklistIndex = null);
                            },
                            child: const Text(
                              'Tandai Selesai', 
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: const Color(0xFF69F0AE), borderRadius: BorderRadius.circular(12)),
        child: const Row(
          children: [
            Icon(Icons.wb_sunny_rounded, color: Colors.orange, size: 24),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TIPS HARI INI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0F3E11))),
                  SizedBox(height: 2),
                  Text('Pastikan kandang selalu bersih dan kering agar entok sehat', style: TextStyle(fontSize: 12, color: Colors.black87)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Color _getProgressColor(int percent) {
    if (percent <= 25) {
      return const Color(0xFFFF3D00);
    } else if (percent <= 50) {
      return Colors.orange;
    } else if (percent <= 75) {
      return Colors.yellow.shade700;
    } else {
      return const Color(0xFF26D057);
    }
  }

  Widget _pakanRow(String nama, String bobot) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(nama, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          Text(':   $bobot', style: TextStyle(fontSize: 12, color: Colors.grey.shade900)),
        ],
      ),
    );
  }
}