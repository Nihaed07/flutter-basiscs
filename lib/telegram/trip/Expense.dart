import 'package:demo/list/list.dart';
import 'package:flutter/material.dart';

class Expense extends StatefulWidget {
  const Expense({super.key});

  @override
  State<Expense> createState() => _ExpenseState();
}

List<Map<String, dynamic>> Expenses = [
  {
    "place": "Manali",
    "Days": "7-dyas",
    "image": "assets/images/Shimla Kullu Manali trip packages.jpg",
    "with": "2-times food & 3 star hotel",
    "Price":
        "Solo:4500 rs\-  Couples 13000 rs\-  Family :5000rs per head, Large package: 7500 per head.",
  },
  {
    "place": "Goa",
    "Days": "5-dyas",

    "image": "assets/images/45_ Patnem Beach, Goa, India.jpg",
    "with": "2-times food & 3 star hotel",
    "Price":
        "Solo:2500 rs\-  Couples 6000 rs\-  Family :3000 per head, Large package: 2000 per head.",
  },
  {
    "place": "Kashmir",
    "image": "assets/images/kashmir.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "10-dyas",

    "Price":
        "Solo:4500 rs\-  Couples 15000 rs\-  Family :5500 per head, Large package: 8000 per head.",
  },
  {
    "place": "Agra",
    "image": "assets/images/Taj Mahal, Agra, Uttar Pradesh, India.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "5-dyas",

    "Price":
        "Solo:2000 rs\-  Couples 6500 rs\-  Family :3000 per head, Large package: 2500 per head.",
  },
  {
    "place": "Shimla",
    "image": "assets/images/shimla.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "9-dyas",

    "Price":
        "Solo:4500 rs\-  Couples 13000 rs\-  Family :5000rs per head, Large package: 7500 per head.",
  },

  {
    "place": "Harihar fort",
    "image":
        "assets/images/View of the Sahyadri mountains atop the Rajgad fort_ #Maharashtra #IncredibleIndia #India #trekking #travel #adventure #forts.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "8-dyas",

    "Price":
        "Solo:3500 rs\-  Couples 8000 rs\-  Family :4000 per head, Large package: 3000 per head.",
  },
  {
    "place": "Lakshadweep",
    "image": "assets/images/lakshadweep.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "15-dyas",

    "Price":
        "Solo:10000 rs\-  Couples 25000 rs\-  Family :11500 per head, Large package: 10500 per head.",
  },
  {
    "place": "Bangalore",
    "image": "assets/images/bangalore.jpg",
    "with": "2-times food & 3 star hotel",
    "Days": "4-dyas",

    "Price":
        "Solo:1500 rs\-  Couples 5000 rs\-  Family :3000 per head, Large package: 2000 per head.",
  },
];

class _ExpenseState extends State<Expense> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Center(
          child: Text(
            'Expense',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: Expenses.length,
        itemBuilder: (context, index) {
          final trips = Expenses[index];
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
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 50),
                            child: Column(
                              children: [
                                Text(
                                  '${trips['Price']}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          '${trips['with']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                         Text(
                          '${trips['Days']}',
                          style: const TextStyle(
                            color: Colors.white,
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
