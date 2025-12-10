import 'package:flutter/material.dart';

import '../Constants/colors.dart';
import 'person_detils.dart';

class BlockList extends StatefulWidget {
  const BlockList({super.key});

  @override
  State<BlockList> createState() => _BlockListState();
}

class _BlockListState extends State<BlockList> {
  int selectedFloor = 1; // Default selected floor

  // Simulating houses per floor
  Map<int, List<Map<String, String>>> housesPerFloor = {
    1: [
      {"number": "101", "name": "John Doe"},
      {"number": "102", "name": "Jane Smith"},
    ],
    2: [
      {"number": "201", "name": "Michael Johnson"},
      {"number": "202", "name": "Emily Davis"},
    ],
    3: [
      {"number": "301", "name": "David Wilson"},
      {"number": "302", "name": "Sophia Brown"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final houses = housesPerFloor[selectedFloor] ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text(
          "BLOCK",
          style: TextStyle(color: AppColors.white),
        ),
      ),
      body: Column(
        children: [
          // Floors row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(10, (index) {
                final floorNumber = index + 1;
                final isSelected = floorNumber == selectedFloor;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedFloor = floorNumber; // update selected floor
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Text(
                      "${floorNumber} Floor",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Flats list
          Expanded(
            child: ListView.builder(
              itemCount: houses.length,
              itemBuilder: (context, index) {
                final house = houses[index];
                return Card(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      // Navigate to next screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PersonDetils(), // Your screen
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.grey[300],
                            radius: 28,
                            child: const Icon(
                              Icons.person,
                              color: Colors.black,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                house["number"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                house["name"]!,
                                style:  TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/*
// Dummy next screen
class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Next Screen")),
      body: const Center(child: Text("Details here")),
    );
  }
}
*/
