import 'package:flutter/material.dart';

class Triphome extends StatefulWidget {
  const Triphome({super.key});

  @override
  State<Triphome> createState() => _TriphomeState();
}

class _TriphomeState extends State<Triphome> {
  List<Map<String, dynamic>> trip = [
    {
      "place": "Manali",
      "Days": "7",
      "image": "assets/images/Shimla Kullu Manali trip packages.jpg",
    },
    {
      "place": "Goa",
      "Days": "5",
      "image": "assets/images/45_ Patnem Beach, Goa, India.jpg",
    },
    {"place": "Kashmir", "Days": "10", "image": "assets/images/kashmir.jpg"},
    {
      "place": "Agra",
      "Days": "5",
      "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    },
    {"place": "Shimla", "Days": "9", "image": "assets/images/shimla.jpg"},
    {
      "place": "Harier Fort",
      "Days": "8",
      "image":
          "assets/images/View of the Sahyadri mountains atop the Rajgad fort_ #Maharashtra #IncredibleIndia #India #trekking #travel #adventure #forts.jpg",
    },
    {
      "place": "Lakshadweep",
      "Days": "15",
      "image": "assets/images/lakshadweep.jpg",
    },
    {"place": "Bangalore", "Days": "4", "image": "assets/images/bangalore.jpg"},
  ];
  String? type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, setStateDialog) {
                  return AlertDialog(
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),

                        child: Text(
                          'Add',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],

                    backgroundColor: Colors.white,
                    title: Text(
                      'Add package',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          maxLength: 10,
                          cursorColor: Colors.lightBlue,
                          decoration: InputDecoration(
                            labelText: 'Add place',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            fillColor: Colors.blueAccent,
                          ),
                        ),
                        TextFormField(
                          maxLength: 3,
                          cursorColor: Colors.lightBlue,
                          decoration: InputDecoration(
                            labelText: 'No Of Days',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            fillColor: Colors.blueAccent,
                          ),
                        ),

                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Text('Type'),
                            ),
                            SizedBox(width: 30),
                            DropdownButton(
                              value: type,
                              items: [
                                DropdownMenuItem(
                                  child: Text('Solo'),
                                  value: 'Solo',
                                ),
                                DropdownMenuItem(
                                  child: Text('Couples'),
                                  value: 'Couples',
                                ),
                                DropdownMenuItem(
                                  child: Text('Family'),
                                  value: 'Family',
                                ),
                              ],

                              onChanged: (value) {
                                setStateDialog(() {
                                  type = value!;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.lightBlue,
      ),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text(
            'Trip Mate',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: trip.length,
        itemBuilder: (context, index) {
          final trips = trip[index];
          return Column(
            children: [
              InkWell(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.all(10),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: AssetImage(
                        trips['image'] ?? 'assets/images/default.jpg',
                      ),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.3),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          trips['place'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Days: ${trips['Days']}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
