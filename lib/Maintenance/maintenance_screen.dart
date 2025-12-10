import 'package:flutter/material.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Maintenance Details",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Example: List of maintenance dues
            Expanded(
              child: ListView(
                children: [
                  _buildMaintenanceCard("Flat A-101", "₹ 5000", "Paid"),
                  _buildMaintenanceCard("Flat A-102", "₹ 4500", "Pending"),
                  _buildMaintenanceCard("Flat B-201", "₹ 6000", "Paid"),
                  _buildMaintenanceCard("Flat B-202", "₹ 4000", "Pending"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaintenanceCard(String flatNo, String amount, String status) {
    Color statusColor = status == "Paid" ? Colors.green : Colors.red;
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.home, color: Colors.blueAccent),
        title: Text(flatNo),
        subtitle: Text("Amount: $amount"),
        trailing: Text(
          status,
          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
