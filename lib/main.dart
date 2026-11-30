import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class Hobi {
  final String nama;
  final String emoji;
  final String deskripsi;
  final Color warna;

  const Hobi({
    required this.nama,
    required this.emoji,
    required this.deskripsi,
    required this.warna,
  });
}

class StatusSibuk {
  final String label;
  final String emoji;
  final String statusTeks;
  final String responOtomatis;
  final Color warna;
  final double tingkatSibuk;

  const StatusSibuk({
    required this.label,
    required this.emoji,
    required this.statusTeks,
    required this.responOtomatis,
    required this.warna,
    required this.tingkatSibuk,
  });
}

class ProfilDiri {
  final String nama;
  final String julukan;
  final String bio;
  final String fotoAsset;
  final List<Hobi> daftarHobi;
  final String nim;
  final String kelas;
  final String prodi;
  final List<String> daftarPeran;
  final List<String> daftarKutipan;

  ProfilDiri({
    required this.nama,
    required this.julukan,
    required this.bio,
    required this.fotoAsset,
    required this.daftarHobi,
    required this.nim,
    required this.kelas,
    required this.prodi,
    required this.daftarPeran,
    required this.daftarKutipan,
  });
}

void main() {
  runApp(const AplikasiPortofolio());
}

class AplikasiPortofolio extends StatefulWidget {
  const AplikasiPortofolio({super.key});

  @override
  State<AplikasiPortofolio> createState() => _AplikasiPortofolioState();
}

class _AplikasiPortofolioState extends State<AplikasiPortofolio> {
  ThemeMode _mode = ThemeMode.light;

  ThemeData _tema(Brightness b) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFF4A6C0),
        brightness: b,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor:
          b == Brightness.light ? const Color(0xFFFFF5F8) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portofolio Hardyanti',
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      themeMode: _mode,
      home: HalamanUtama(
        onGantiTema: () {
          setState(() {
            _mode =
                _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
          });
        },
      ),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  final VoidCallback onGantiTema;
  const HalamanUtama({super.key, required this.onGantiTema});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama>
    with SingleTickerProviderStateMixin {
  final dataSaya = ProfilDiri(
    nama: "HARDYANTI",
    julukan: "Informatics Engineering Student",
    bio:
        "Halo! Ini adalah aplikasi Flutter pertama saya. Saya suka mengeksplorasi "
        "teknologi baru, merancang tampilan aplikasi, dan menjaga energi lewat "
        "olahraga, traveling, serta terus belajar hal-hal baru!",
    fotoAsset: "assets/foto.jpg",
    daftarHobi: const [
      Hobi(
        nama: "Berolahraga",
        emoji: "🏃‍♀️",
        deskripsi:
            "Mulai dari jogging santai sampai workout rutin, olahraga bikin "
            "badan tetap bugar, pikiran segar, dan melatih konsistensi setiap hari.",
        warna: Color(0xFFFFD6E4),
      ),
      Hobi(
        nama: "Traveling",
        emoji: "✈️",
        deskripsi:
            "Menjelajahi tempat baru, menikmati keindahan alam, dan "
            "mengabadikan momen seru yang selalu memberi sudut pandang segar.",
        warna: Color(0xFFFFE5EC),
      ),
      Hobi(
        nama: "Belajar Hal Baru",
        emoji: "🚀",
        deskripsi:
            "Selalu penasaran mencoba skill baru, mulai dari ngoding aplikasi "
            "Flutter, desain UI, hingga eksplorasi dunia teknologi terkini.",
        warna: Color(0xFFFAD2E1),
      ),
    ],
    nim: "260202045",
    kelas: "TI1D",
    prodi: "Teknik Informatika",
    daftarPeran: [
      "Beginner Mobile Developer",
      "Sport Enthusiast 🏃‍♀️",
      "Travel Explorer ✈️",
      "Lifelong Learner 🚀",
    ],
    daftarKutipan: [
      "Setiap ahli pernah menjadi pemula.",
      "Terus bergerak, jelajahi tempat baru, dan jangan pernah berhenti belajar hal yang menantang.",
      "Jangan takut salah, karena error adalah guru terbaik programmer.",
      "Langkah kecil yang konsisten hari ini akan membawamu ke tempat-tempat luar biasa.",
    ],
  );

  final List<StatusSibuk> daftarStatusSibuk = const [
    StatusSibuk(
      label: "Lagi Luang",
      emoji: "🌸",
      statusTeks: "Free & Siap Diskusi!",
      responOtomatis:
          "Lagi santai nih! Boleh banget kalau mau ajak ngobrol, kolaborasi project, atau tukar ide.",
      warna: Color(0xFF6BCB77),
      tingkatSibuk: 0.2,
    ),
    StatusSibuk(
      label: "Nugas & Ngoding",
      emoji: "💻",
      statusTeks: "Mode Fokus di Depan Laptop",
      responOtomatis:
          "Lagi ngejar deadline tugas kuliah & ngulik Flutter. Chat tetap dibaca kok, tapi agak slow respon ya!",
      warna: Color(0xFFF4A6C0),
      tingkatSibuk: 0.75,
    ),
    StatusSibuk(
      label: "Olahraga / Trip",
      emoji: "🏃‍♀️",
      statusTeks: "Lagi Di Luar & Recharge Energi",
      responOtomatis:
          "Sedang olahraga atau jalan-jalan cari suasana baru. Nanti setelah selesai pasti langsung dikabari!",
      warna: Color(0xFFFF9F1C),
      tingkatSibuk: 0.6,
    ),
    StatusSibuk(
      label: "Super Sibuk",
      emoji: "🔥",
      statusTeks: "Full Jadwal Kuliah & Kegiatan",
      responOtomatis:
          "Jadwal lagi padat-padatnya hari ini. Kalau ada hal penting, langsung drop pesan saja ya!",
      warna: Color(0xFFFF5D8F),
      tingkatSibuk: 0.95,
    ),
  ];

  bool isAvailable = true;
  int poinEksplorasi = 0;
  int indeksKutipan = 0;
  int indeksPeran = 0;
  int indeksSibuk = 0;
  int? hobiTerbuka;

  late final AnimationController _ctrl;
  Timer? _timerPeran;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _timerPeran = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() {
        indeksPeran = (indeksPeran + 1) % dataSaya.daftarPeran.length;
      });
    });
  }

  @override
  void dispose() {
    _timerPeran?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  String get _levelExplorer {
    if (poinEksplorasi < 5) return "Pemula Aktif 🌱";
    if (poinEksplorasi < 10) return "Sporty Explorer 🏃‍♀️";
    if (poinEksplorasi < 20) return "Passionate Adventurer ✈️";
    return "Unstoppable Learner 👑";
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(teks),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Widget _muncul(int urutan, Widget child) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + urutan * 180),
      curve: Curves.easeOutCubic,
      builder: (context, v, c) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 30 * (1 - v)), child: c),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final gelap = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Portofolio Hardyanti"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            tooltip: gelap ? "Mode terang" : "Mode gelap",
            icon: Icon(gelap ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onGantiTema,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                _muncul(0, _kartuIdentitas(gelap)),
                const SizedBox(height: 28),
                _muncul(1, _bagianHobi()),
                const SizedBox(height: 28),
                _muncul(2, _kartuStatusKesibukan(gelap)),
                const SizedBox(height: 20),
                _muncul(3, _kartuAktivitas()),
                const SizedBox(height: 20),
                _muncul(4, _kartuKutipan()),
                const SizedBox(height: 20),
                _muncul(5, _kartuKontak()),
                const SizedBox(height: 24),
                Text(
                  "© 2026 ${dataSaya.nama}",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _melayang(Alignment a, String emoji, double fase, double ukuran) {
    final t = _ctrl.value * 2 * pi;
    return Align(
      alignment: a,
      child: Transform.translate(
        offset: Offset(0, 8 * sin(t + fase)),
        child: Text(emoji, style: TextStyle(fontSize: ukuran)),
      ),
    );
  }

  Widget _lencana(IconData ikon, String teks, bool gelap) {
    final warnaTeks = gelap ? Colors.white : const Color(0xFF4A192C);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: gelap ? Colors.white24 : Colors.white70,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: warnaTeks),
          const SizedBox(width: 6),
          Text(teks, style: TextStyle(fontSize: 12, color: warnaTeks)),
        ],
      ),
    );
  }

  Widget _kartuIdentitas(bool gelap) {
    final warnaNama = gelap ? Colors.white : const Color(0xFF4A192C);
    final warnaSub = gelap ? Colors.white70 : const Color(0xFF7A3550);

    return Card(
      elevation: 6,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gelap
                    ? const [Color(0xFF5C263B), Color(0xFF8A435E)]
                    : const [Color(0xFFF6B4CA), Color(0xFFFCE1EB)],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _ctrl,
                    builder: (context, _) => Stack(
                      children: [
                        _melayang(const Alignment(-0.95, -0.9), "🌸", 0, 22),
                        _melayang(const Alignment(0.95, -0.7), "✈️", 1.5, 24),
                        _melayang(const Alignment(-0.9, 0.2), "🏃‍♀️", 3.0, 22),
                        _melayang(const Alignment(0.92, 0.35), "🚀", 4.5, 24),
                        _melayang(const Alignment(0.6, -0.95), "✨", 2.2, 16),
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    AnimatedBuilder(
                      animation: _ctrl,
                      builder: (context, child) => Transform.scale(
                        scale: 1 + 0.025 * sin(_ctrl.value * 2 * pi),
                        child: child,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            dataSaya.fotoAsset,
                            width: 112,
                            height: 112,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 112,
                                height: 112,
                                color: const Color(0xFFF4A6C0),
                                alignment: Alignment.center,
                                child: const Text(
                                  "H",
                                  style: TextStyle(
                                    fontSize: 42,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4A192C),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      dataSaya.nama,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: warnaNama,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.6),
                            end: Offset.zero,
                          ).animate(anim),
                          child: child,
                        ),
                      ),
                      child: Text(
                        dataSaya.daftarPeran[indeksPeran],
                        key: ValueKey<int>(indeksPeran),
                        style: TextStyle(fontSize: 15, color: warnaSub),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _lencana(Icons.badge, "NIM ${dataSaya.nim}", gelap),
                        _lencana(Icons.class_, "Kelas ${dataSaya.kelas}", gelap),
                        _lencana(Icons.computer, dataSaya.prodi, gelap),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ActionChip(
                  avatar: Icon(
                    Icons.circle,
                    size: 12,
                    color: isAvailable ? Colors.green : Colors.pinkAccent,
                  ),
                  label: Text(
                    isAvailable ? "Siap Berkolaborasi" : "Sedang Fokus Belajar",
                  ),
                  onPressed: () {
                    setState(() {
                      isAvailable = !isAvailable;
                    });
                  },
                ),
                const Divider(height: 30),
                Text(
                  dataSaya.bio,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bagianHobi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Hobi & Minat Saya",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          "Ketuk kartu untuk membaca ceritanya",
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < dataSaya.daftarHobi.length; i++)
          _kartuHobi(i, dataSaya.daftarHobi[i]),
      ],
    );
  }

  Widget _kartuHobi(int i, Hobi h) {
    final buka = hobiTerbuka == i;
    const teksGelapPink = Color(0xFF4A192C);

    return Card(
      color: h.warna,
      elevation: buka ? 5 : 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          setState(() {
            hobiTerbuka = buka ? null : i;
          });
        },
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(h.emoji, style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        h.nama,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: teksGelapPink,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: buka ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: const Icon(Icons.expand_more, color: teksGelapPink),
                    ),
                  ],
                ),
                if (buka)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      h.deskripsi,
                      style: const TextStyle(height: 1.5, color: teksGelapPink),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _kartuStatusKesibukan(bool gelap) {
    final s = daftarStatusSibuk[indeksSibuk];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "📅 Lagi Sibuk Nggak Hari Ini?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "Cek status kesibukan Hardyanti secara real-time",
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(daftarStatusSibuk.length, (i) {
                return ChoiceChip(
                  label: Text(
                      "${daftarStatusSibuk[i].emoji} ${daftarStatusSibuk[i].label}"),
                  selected: indeksSibuk == i,
                  onSelected: (_) {
                    setState(() {
                      indeksSibuk = i;
                    });
                  },
                );
              }),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: gelap
                    ? Colors.white.withOpacity(0.06)
                    : const Color(0xFFFFF0F5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: s.warna.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.circle, size: 11, color: s.warna),
                          const SizedBox(width: 8),
                          Text(
                            s.statusTeks,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${(s.tingkatSibuk * 100).toInt()}% Sibuk",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: s.warna,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: s.tingkatSibuk),
                      duration: const Duration(milliseconds: 400),
                      builder: (context, val, _) => LinearProgressIndicator(
                        value: val,
                        minHeight: 9,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(s.warna),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      s.responOtomatis,
                      key: ValueKey<int>(indeksSibuk),
                      style: const TextStyle(fontSize: 13, height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                _pesan(
                    "Notifikasi 'Colek Hardyanti' terkirim! Status saat ini: ${s.label} ${s.emoji}");
              },
              icon: const Icon(Icons.notifications_active_outlined, size: 18),
              label: const Text("Colek / Kirim Sapaan"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuAktivitas() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "🌸 Tracker Energi & Eksplorasi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "Level: $_levelExplorer",
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: (poinEksplorasi % 10) / 10,
              minHeight: 10,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: Text(
                poinEksplorasi == 0
                    ? "Siap memulai petualangan hari ini..."
                    : "✨" * min(poinEksplorasi, 30),
                key: ValueKey<int>(poinEksplorasi),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      poinEksplorasi++;
                    });
                    if (poinEksplorasi % 10 == 0) {
                      _pesan("Keren! $poinEksplorasi poin eksplorasi tercapai 🎉");
                    }
                  },
                  icon: const Icon(Icons.bolt),
                  label: Text("Tambah Aktivitas ($poinEksplorasi)"),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      poinEksplorasi = 0;
                    });
                  },
                  child: const Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuKutipan() {
    final warna = Theme.of(context).colorScheme;
    return Card(
      elevation: 2,
      color: warna.secondaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.format_quote, size: 36, color: warna.onSecondaryContainer),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                dataSaya.daftarKutipan[indeksKutipan],
                key: ValueKey<int>(indeksKutipan),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                  color: warna.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  indeksKutipan =
                      (indeksKutipan + 1) % dataSaya.daftarKutipan.length;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Kutipan Lainnya"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuKontak() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Hubungi Saya",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text("Email"),
            subtitle: const Text("hardyantihared@gmail.com"),
            onTap: () =>
                _pesan("Terima kasih telah menghubungi email Hardyanti!"),
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt_outlined),
            title: const Text("Instagram"),
            subtitle: const Text("@hardyntiiiii"),
            onTap: () =>
                _pesan("Terima kasih telah menghubungi Instagram Hardyanti!"),
          ),
          ListTile(
            leading: const Icon(Icons.work_outline),
            title: const Text("LinkedIn"),
            subtitle: const Text("linkedin.com/in/hardyanti"),
            onTap: () =>
                _pesan("Terima kasih telah menghubungi LinkedIn Hardyanti!"),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}