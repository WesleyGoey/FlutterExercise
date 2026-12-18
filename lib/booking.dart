import 'package:flutter/material.dart';

class Booking extends StatefulWidget {
  const Booking({super.key});

  @override
  State<Booking> createState() => _BookingState();
}

class _BookingState extends State<Booking> {
  // Controller dipakai untuk membaca isi setiap TextField
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> bookNow() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final city = cityController.text.trim();

    // Kalau ada satu saja yang kosong, booking gagal
    if (name.isEmpty || email.isEmpty || phone.isEmpty || city.isEmpty) {
      await showMessage('Booking Failed', 'Please fill all form field!');
      return;
    }

    await showMessage(
      'Booking Confirmation',
      'Name: $name\nEmail: $email\nPhone: $phone\nCity: $city',
    );
    // Setelah OK pada konfirmasi, kembali ke halaman Home
    if (mounted) Navigator.pop(context);
  }

  Future<void> showMessage(String title, String message) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            buildField(nameController, 'Full Name', 'Your full name',
                Icons.account_circle, TextInputType.name),
            buildField(emailController, 'Email Address', 'Your email address',
                Icons.email, TextInputType.emailAddress),
            buildField(phoneController, 'Phone Number', 'Your phone number',
                Icons.phone_android, TextInputType.phone),
            buildField(cityController, 'City', "Your domicile's city",
                Icons.location_city, TextInputType.text),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: bookNow,
              icon: const Icon(Icons.save),
              label: const Text('Book Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(
    TextEditingController controller,
    String label,
    String hint,
    IconData icon,
    TextInputType keyboardType,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
