import 'package:flutter/material.dart';

import 'booking.dart';

// Stateful karena ikon hati bisa berubah saat diklik
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isLoved = false;

  static const String description =
      'Our resort is a comfortable place to stay and relax in the cool air of '
      'Batu. It offers two food and beverage venues, swimming pools, a spa, a '
      'fitness center, a kids playground and meeting rooms for large events.\n\n'
      'Families are very welcome here. The hotel is designed for the needs of '
      'every guest, big and small, with many activities for children and a '
      'pool with a slide.\n\n'
      'Try our menu of drinks and light meals, available 24 hours. Whenever '
      'you feel like eating, we are ready to serve you. Our business center '
      'also provides computers, internet, photocopying, printing and fax.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mission 1')),
      body: Stack(
        children: [
          // Lapis 1: background gradasi
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFBBD6F5), Color(0xFFDADADA)],
              ),
            ),
          ),
          // Lapis 2: isi halaman, dibagi dengan perbandingan flex 2 : 1 : 4
          Column(
            children: [
              Expanded(flex: 2, child: _buildMainImage()),
              Expanded(flex: 1, child: _buildThumbnails()),
              Expanded(flex: 4, child: _buildDescription()),
            ],
          ),
          // Lapis 3: tombol Book Now, tidak ikut bergeser saat teks di-scroll
          Align(
            alignment: Alignment.bottomRight,
            child: _buildBookButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainImage() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset('images/hotel.png', fit: BoxFit.cover),
        Positioned(
          top: 12,
          right: 12,
          child: FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: () => setState(() => isLoved = !isLoved),
            child: Icon(
              Icons.favorite,
              color: isLoved ? Colors.red : Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThumbnails() {
    return Row(
      children: [
        for (int i = 1; i <= 4; i++)
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage('images/room$i.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDescription() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            'Welcome to Golden Tulip Holland Batu',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        // ListView supaya teks yang panjang bisa di-scroll
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            children: const [
              Text(description, style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }

  // Terlihat seperti floating action button, tapi dibuat dengan InkWell
  Widget _buildBookButton() {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFF90CAF9), Color(0xFFE0E0E0)],
          ),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Booking()),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Text(
                'Book Now',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
