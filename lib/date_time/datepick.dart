import 'package:flutter/material.dart';

class Datepick extends StatefulWidget {
  const Datepick({super.key});

  @override
  State<Datepick> createState() => _DatepickState();
}

class _DatepickState extends State<Datepick> {
  String date = 'Date';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Text(
            'Date picker',
            style: TextStyle(
                color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Container(
        color: Colors.black,
        height: double.infinity,
        width: double.infinity,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SelectableText(
                    date,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 50,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () async {
                  final DateTime? pickdate = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1980),
                      lastDate: DateTime(2),
                      initialDate: DateTime.now());
                  if (pickdate != null)
                    setState(() {
                      date =
                          '${pickdate.day}/${pickdate.month}/${pickdate.year}';
                    });
                },
                child: Container(
                  height: 40,
                  width: 130,
                  child: Center(
                      child: Text(
                    'Pick date',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  )),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
