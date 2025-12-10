import 'package:flutter/material.dart';

class PersonDetils extends StatefulWidget {
  const PersonDetils({super.key});

  @override
  State<PersonDetils> createState() => _PersonDetilsState();
}

class _PersonDetilsState extends State<PersonDetils> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Person Details"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Photo
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[300],
             child: Image(image: AssetImage("assets/images/images.jpg")),
            ),
            const SizedBox(height: 20),

            detailTile("Full Name", "Harsh Patel"),
            detailTile("Email", "harshpatel@gmail.com"),
            detailTile("Mobile", "+91 98765 43210"),
            detailTile("Gender", "Male"),
            detailTile("Age", "23"),
            detailTile("Address", "Ahmedabad, Gujarat"),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Edit Details"),
            )
          ],
        ),
      ),
    );
  }

  Widget detailTile(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 15)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 15)),
        ],
      ),
    );
  }
}
