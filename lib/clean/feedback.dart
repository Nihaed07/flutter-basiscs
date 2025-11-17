import 'package:flutter/material.dart';

class Feedback1 extends StatefulWidget {
  const Feedback1({super.key});

  @override
  State<Feedback1> createState() => _Feedback1State();
}

class _Feedback1State extends State<Feedback1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shape: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(39, 0, 0, 0),
            width: 1,
          ),
        ),
        title: Center(
          child: Text(
            'Provide Feedback',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Text(
                  'How was the service ?',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.star, size: 50)),
                IconButton(onPressed: () {}, icon: Icon(Icons.star, size: 50)),
                IconButton(onPressed: () {}, icon: Icon(Icons.star, size: 50)),
                IconButton(onPressed: () {}, icon: Icon(Icons.star, size: 50)),
                IconButton(onPressed: () {}, icon: Icon(Icons.star, size: 50)),
              ],
            ),
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.only(right: 250),
              child: Text(
                'Additional Comments',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              minLines: 6,
              maxLines: 6,

              maxLength: null,
              decoration: InputDecoration(
                hintText: 'Share your experience and suggestions...',
                hintStyle: const TextStyle(color: Colors.grey),
                // label: Text('Share your experience and suggestions...'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              keyboardType: TextInputType.multiline,
            ),
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: InkWell(
                onTap: () {},
                child: Container(
                  child: Center(
                    child: Text(
                      'Submit',
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Color.fromARGB(255, 11, 139, 16),
                  ),
                  height: 60,
                  width: double.infinity,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
