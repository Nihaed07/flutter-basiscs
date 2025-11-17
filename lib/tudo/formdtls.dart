import 'package:flutter/material.dart';

class Formdtls extends StatefulWidget {
  String name;

  String age;

  String gender;

  List<String> languages;

  Formdtls(
      {super.key,
      required this.name,
      required this.age,
      required this.gender,
      required this.languages});

  @override
  State<Formdtls> createState() => _FormdtlsState();
}

class _FormdtlsState extends State<Formdtls> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Table(
          children: [
            TableRow(
              children: [
                Text('Name', style: TextStyle(fontSize: 20)),
                Text(': ${widget.name}', style: TextStyle(fontSize: 20)),
              ],
            ),
            TableRow(children: [
              Text('Gender', style: TextStyle(fontSize: 20)),
              Text(': ${widget.gender}', style: TextStyle(fontSize: 20)),
            ]),
            TableRow(children: [
              Text('Age', style: TextStyle(fontSize: 20)),
              Text(': ${widget.age}', style: TextStyle(fontSize: 20)),
            ]),
            TableRow(children: [
              Text('Languages Known', style: TextStyle(fontSize: 20)),
              Text(': ${widget.languages.join(',')}',
                  style: TextStyle(fontSize: 20)),
            ]),
          ],
        ),
      ),
    );
  }
}
