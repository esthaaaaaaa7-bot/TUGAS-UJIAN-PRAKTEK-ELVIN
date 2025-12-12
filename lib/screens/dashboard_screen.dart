import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: const Text("FoodWise"),
        backgroundColor: Colors.black26,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _auth.signOut().then(
              (_) => Navigator.pushReplacementNamed(context, '/login'),
            ),
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFF8A4FFF), Color(0xFFFF5F8F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Halo! Yuk Belajar Gizi 🍱",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Pilih materi, lihat rekomendasi bekal, dan kerjakan quiz!",
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 30),

                // SECTION TITLE
                _sectionTitle("Informasi Nutrisi"),

                // INFO CARDS
                _infoCard(
                  icon: Icons.bolt,
                  title: "Protein",
                  description:
                      "Membangun otot, memperbaiki jaringan tubuh. Contoh: ayam, telur, ikan.",
                  color: Colors.orange,
                ),

                _infoCard(
                  icon: Icons.energy_savings_leaf,
                  title: "Karbohidrat",
                  description:
                      "Sumber energi utama. Contoh: nasi, roti gandum, jagung.",
                  color: Colors.green,
                ),

                _infoCard(
                  icon: Icons.local_florist,
                  title: "Vitamin",
                  description:
                      "Meningkatkan imun & kesehatan mata. Contoh: jeruk, wortel, bayam.",
                  color: Colors.pinkAccent,
                ),

                const SizedBox(height: 30),

                // NEW SECTION: REKOMENDASI BEKAL
                _sectionTitle("Rekomendasi Bekal Sehat"),

                _mealCard(
                  emoji: "🍱",
                  title: "Bento Ayam Panggang",
                  description:
                      "Mengandung karbohidrat, protein, & serat yang seimbang.",
                ),
                _mealCard(
                  emoji: "🥗",
                  title: "Salad Sayur + Telur",
                  description:
                      "Kaya vitamin & protein, cocok untuk makan siang ringan.",
                ),
                _mealCard(
                  emoji: "🥪",
                  title: "Roti Gandum + Keju",
                  description:
                      "Sumber energi tahan lama dan praktis dibawa.",
                ),
                _mealCard(
                  emoji: "🍙",
                  title: "Onigiri Isi Tuna",
                  description:
                      "Karbohidrat dari nasi + protein sehat dari tuna.",
                ),

                const SizedBox(height: 30),

                // MINI QUIZ
                _sectionTitle("Mulai Mini Quiz"),
                _quizStartCard(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  // INFO CARD
  Widget _infoCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(description,
                      style: const TextStyle(color: Colors.black87)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // REKOMENDASI BEKAL CARD
  Widget _mealCard({
    required String emoji,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 7,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // QUIZ START CARD
  Widget _quizStartCard(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Uji Pengetahuan Gizi Kamu!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text("Jawab pertanyaan dan kumpulkan XP 🎯"),
            const SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/quiz');
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow),
                  SizedBox(width: 8),
                  Text(
                    "Mulai Quiz",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
