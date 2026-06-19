import 'package:flutter/material.dart';
// TODO: Sesuaikan nama import di bawah ini jika nama file model kanda berbeda
import '../models/panduan_model.dart'; 
import 'detail_panduan_screen.dart';

class PanduanScreen extends StatelessWidget {
  // Callback untuk memicu perpindahan tab di Dashboard Utama kanda
  final Function(int)? onTabSwitch;

  const PanduanScreen({super.key, this.onTabSwitch});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi list data tetap dipertahankan sesuai referensi awal kanda
    final List<PanduanModel> listPanduan = [
      PanduanModel(
        title: 'Cara mencah pakan',
        subtitle: 'Langkah mencacah pakan agar entok lebih mudah makan',
        iconTopik: Icons.restaurant_menu, 
        bannerImageUrl: 'https://images.unsplash.com/photo-1595974482597-4b8da8879bc5?q=80&w=600&auto=format&fit=crop',
        langkahList: [
          LangkahPanduan(nomor: 1, deskripsi: 'Pilih bahan pakan yang masih segar dan layak digunakan', iconLangkah: Icons.grass),
          LangkahPanduan(nomor: 2, deskripsi: 'Cuci bahan pakan dari kotoran atau debu', iconLangkah: Icons.water_drop),
          LangkahPanduan(nomor: 3, deskripsi: 'Potong bahan pakan menjadi ukuran yang mudah dimakan entok', iconLangkah: Icons.content_cut),
          LangkahPanduan(nomor: 4, deskripsi: 'Gabungkan dengan dedak atau bahan pakan lainnya', iconLangkah: Icons.blender),
          LangkahPanduan(nomor: 5, deskripsi: 'Sajikan pakan pada tempat makan yang bersih', iconLangkah: Icons.restaurant),
        ],
        perhatian: 'Jangan gunakan bahan pakan yang busuk berjamur karena dapat membahayakan kesehatan entok',
        catatan: 'Lakukan pencacahan secukupnya dan segera berikan kepada entok agar pakan tetap segar',
      ),
      PanduanModel(
        title: 'Cara memberi pakan entok',
        subtitle: 'Panduan memberi pakan yang tepat dan benar',
        iconTopik: Icons.pets,
        bannerImageUrl: 'https://images.unsplash.com/photo-1485872299829-c673f5194813?q=80&w=600&auto=format&fit=crop',
        langkahList: [
          LangkahPanduan(nomor: 1, deskripsi: 'Pilih pakan seperti jagung, dedak, sayuran atau pakan campuran', iconLangkah: Icons.grain),
          LangkahPanduan(nomor: 2, deskripsi: 'Berikan pakan sesuai jumlah entok agar tidak berlebih dan terbuang', iconLangkah: Icons.scale),
          LangkahPanduan(nomor: 3, deskripsi: 'Gunakan wadah yang bersih dan letakkan di tempat yang aman', iconLangkah: Icons.all_out),
          LangkahPanduan(nomor: 4, deskripsi: 'Perhatikan nafsu makan dan kondisi entok setiap hari', iconLangkah: Icons.visibility),
          LangkahPanduan(nomor: 5, deskripsi: 'Buang pakan yang tidak habis agar tidak basi dan menjaga kebersihan', iconLangkah: Icons.delete_sweep),
        ],
        perhatian: 'Pakan yang berjamur atau kotor dapat menyebabkan entok sakit. Pastikan pakan selalu bersih dan segar',
        catatan: 'Berikan pakan 2 kali sehari (pagi dan sore) secara rutin agar entok tetap sehat dan pertumbuhannya optimal',
      ),
      PanduanModel(
        title: 'Cara mengeringkan BSF',
        subtitle: 'Proses pengeringan BSF agar tahan lama dan berkualitas',
        iconTopik: Icons.bug_report,
        bannerImageUrl: 'https://images.unsplash.com/photo-1576086213369-97a306d36557?q=80&w=600&auto=format&fit=crop',
        langkahList: [
          LangkahPanduan(nomor: 1, deskripsi: 'Pilih BSF yang bersih dan siap diproses', iconLangkah: Icons.done_all),
          LangkahPanduan(nomor: 2, deskripsi: 'Bersihkan BSF menggunakan air bersih untuk menghilangkan kotoran', iconLangkah: Icons.cleaning_services),
          LangkahPanduan(nomor: 3, deskripsi: 'Tiriskan BSF dan biarkan beberapa saat hingga air berkurang', iconLangkah: Icons.opacity),
          LangkahPanduan(nomor: 4, deskripsi: 'Jemur BSF di bawah sinar matahari atau gunakan alat pengering hingga kadar air berkurang', iconLangkah: Icons.wb_sunny),
          LangkahPanduan(nomor: 5, deskripsi: 'Simpan BSF kering ke wadah yang bersih dan tertutup rapat', iconLangkah: Icons.inventory),
        ],
        perhatian: 'Pastikan BSF benar-benar kering sebelum disimpan agar tidak berjamur dan tetap aman',
        catatan: 'Pastikan BSF kering di tempat yang sejuk untuk menjaga kualitas serta daya simpannya',
      ),
      PanduanModel(
        title: 'Cara mengairi Pertanian',
        subtitle: 'Panduan mengairi tanaman untuk hasil yang maksimal',
        iconTopik: Icons.agriculture,
        bannerImageUrl: 'https://images.unsplash.com/photo-1500937386664-56d1dfef3854?q=80&w=600&auto=format&fit=crop',
        langkahList: [
          LangkahPanduan(nomor: 1, deskripsi: 'Pastikan lahan dan saluran air dalam kondisi baik', iconLangkah: Icons.landscape),
          LangkahPanduan(nomor: 2, deskripsi: 'Gunakan air dari sumur, kolam, atau saluran irigasi yang tersedia', iconLangkah: Icons.waves),
          LangkahPanduan(nomor: 3, deskripsi: 'Arahkan air menuju area tanaman yang membutuhkan', iconLangkah: Icons.trending_flat),
          LangkahPanduan(nomor: 4, deskripsi: 'Pastikan seluruh tanaman mendapatkan pasokan air yang cukup', iconLangkah: Icons.check_circle_outline),
          LangkahPanduan(nomor: 5, deskripsi: 'Hentikan pengairan setelah lahan cukup basah untuk menghindari pemborosan', iconLangkah: Icons.do_not_disturb_on),
        ],
        perhatian: 'Jangan mengairi lahan secara berlebihan karena dapat menyebabkan genangan dan merusak tanaman',
        catatan: 'Lakukan pengairan pada pagi atau sore hari agar penyerapan air lebih optimal',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // ==================== HEADER PANDUAN (FIXED KONSISTEN) ====================
          Container(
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
                        'Panduan', 
                        style: TextStyle(
                          color: Colors.white, 
                          fontSize: 16, 
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Panduan Kegiatan Harian', 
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
                    onPressed: () {
                      // Aksi ke halaman riwayat notifikasi kanda bos
                    },
                  ),
                ),
              ],
            ),
          ),

          // ==================== KONTEN UTAMA DENGAN SCROLL ====================
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ==================== BANNER CARD UTAMA (FIXED POSISI) ====================
                  // Mengganti Transform.translate negatif dengan Padding + SizedBox teratur agar posisi turun ke bawah secara aman
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08), 
                            blurRadius: 16, 
                            offset: const Offset(0, 8),
                          )
                        ],
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Panduan\nPenjaga Entok', 
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Ikuti panduan di bawah untuk menjaga entok tetap sehat, produktif dan lingkungan tetap bersih',
                                  style: TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 12),
                          CircleAvatar(
                            radius: 36,
                            backgroundColor: Color(0xFFE8F5E9),
                            child: Icon(Icons.pets, size: 36, color: Color(0xFF26D057)),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ==================== LIST TOPIK PANDUAN ====================
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                    child: Row(
                      children: [
                        Icon(Icons.library_books, color: Color(0xFF1B5E20), size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Topik Panduan',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: listPanduan.length,
                      itemBuilder: (context, index) {
                        final data = listPanduan[index];
                        return GestureDetector(
                          onTap: () async {
                            final int? targetIndex = await Navigator.push<int>(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailPanduanScreen(dataPanduan: data),
                              ),
                            );

                            if (targetIndex != null && onTabSwitch != null && context.mounted) {
                              onTabSwitch!(targetIndex);
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFC2F8C4),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Colors.white60,
                                  child: Icon(data.iconTopik, color: const Color(0xFF1B5E20), size: 20),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data.title,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F3E11)),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        data.subtitle,
                                        style: const TextStyle(fontSize: 11, color: Color(0xFF2E5A30)),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF1B5E20), size: 14)
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // ==================== TIPS BOX BAWAH ====================
                  Padding(
                    padding: const EdgeInsets.all(20),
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
                                Text('TIPS HARI INI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Color(0xFF0F3E11))),
                                SizedBox(height: 2),
                                Text('Lakukan setiap kegiatan dengan rutin dan penuh tanggung jawab', style: TextStyle(fontSize: 12, color: Colors.black87)),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}