import 'package:flutter/material.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  List<Map<String, dynamic>> items = [
    {
      'head': 'Dry Waste Pickup',
      'location': '123 Eco-Lane, Green City',
      'date': '2024-07-28 10:00 AM',
      'status': 'Collected',
    },
    {
      'head': 'Recyclable Goods',
      'location': '45 Green Park Avenue',
      'date': '2024-07-27 02:30 PM',
      'status': 'Accepted',
    },
    {
      'head': 'Organic Compostables',
      'location': '78 Gardenia Street',
      'date': '2024-07-26 09:00 AM',
      'status': 'Pending',
    },
    {
      'head': 'E-waste Collection',
      'location': '10 Tech Hub Blvd',
      'date': '2024-07-25 11:45 AM',
      'status': 'Collected',
    },
    {
      'head': 'Mixed Waste',
      'location': '22 Community Drive',
      'date': '2024-07-24 03:15 PM',
      'status': 'Pending',
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'Collected':
        return Colors.green.shade100;
      case 'Accepted':
        return Colors.green.shade100;
      case 'Pending':
        return Colors.grey.shade200;
      default:
        return Colors.grey.shade200;
    }
  }

  Color getStatusTextColor(String status) {
    switch (status) {
      case 'Collected':
        return Colors.green;
      case 'Accepted':
        return Colors.green;
      case 'Pending':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: const Center(
          child: Text('Welcome, Alex', style: TextStyle(color: Colors.black)),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              'assets/images/package_2_24dp_1F1F1F_FILL0_wght400_GRAD0_opsz24.png',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Request Garbage Pickup',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                height: 120,
                width: 450,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Your Recent Requests',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            // Recent Requests List
            Column(
              children: items.map((item) {
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['head'],
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: getStatusColor(item['status']),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                item['status'],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: getStatusTextColor(item['status']),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 18),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                item['location'],
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        Row(
                          children: [
                            const Icon(Icons.calendar_month, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              item['date'],
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
