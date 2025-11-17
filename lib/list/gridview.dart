import 'package:flutter/material.dart';

class gridview extends StatefulWidget {
  const gridview({super.key});

  @override
  State<gridview> createState() => _gridviewState();
}

class _gridviewState extends State<gridview> {
  List<IconData> icon = [
    Icons.shopping_cart_outlined,
    Icons.home_outlined,
    Icons.work_outline,
    Icons.play_arrow_outlined,
    Icons.local_offer_outlined,
    Icons.menu_book_sharp
  ];
  List<String> text = [
    'Buying',
    'Selling',
    'Trades',
    'Videos',
    'Deals',
    'Case Study'
  ];

  // Color color= Colors.white;

  int? selectIndex;

  Color color = Color.fromARGB(32, 66, 8, 225);

  // const Color.fromARGB(32, 66, 8, 225);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(210, 255, 255, 255),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(32, 66, 8, 225),
                  image: DecorationImage(
                      alignment: AlignmentGeometry.center,
                      image: AssetImage(
                          'assets/images/Screenshot_2025-09-16_090832-removebg-preview.png'))),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              width: 450,
              margin: EdgeInsets.all(10),
              child: GridView.builder(
                  itemCount: icon.length,
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey[200]!, blurRadius: 1.6)
                            ],
                            color: selectIndex == index ? color : Colors.white,
                            borderRadius: BorderRadius.circular(30)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              icon[index],
                              size: 100,
                              color: Color.fromARGB(183, 66, 8, 225),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              text[index],
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: const Color.fromARGB(183, 66, 8, 225)),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
