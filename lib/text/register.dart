import 'package:demo/text/login.dart';
import 'package:flutter/material.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            // border: Border.all(width: 10, color: Colors.black),
            // borderRadius: BorderRadius.circular(20),
            color: Color.fromARGB(238, 30, 26, 25),
          ),
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(
                height: 80,
              ),
              Icon(
                Icons.lock,
                size: 100,
                color: Color.fromARGB(210, 255, 255, 255),
              ),
              SizedBox(height: 80),
              SelectableText(
                'Lets create a account for you',
                style: TextStyle(
                    fontFamily: "font5",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  // maxLines: 1,
                  // maxLength: 15,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 10,
                          ),
                          borderRadius: BorderRadius.circular(15)),
                      labelText: 'Enter you email',
                      // helperText: 'eg:-name123@gmail.com',
                      hintText: 'type here',
                      prefix: Icon(
                        Icons.email,
                        color: Colors.white,
                      ),
                      labelStyle: TextStyle(color: Colors.white),
                      helperStyle: TextStyle(color: Colors.white),
                      hintStyle: TextStyle(color: Colors.white)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  // maxLines: 1,
                  // maxLength: 20,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 10, color: Colors.white),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefix: Icon(
                      Icons.password,
                      color: Colors.white,
                    ),
                    labelText: 'Password',
                    labelStyle: TextStyle(color: Colors.white),
                    hintText: 'password here',
                    hintStyle: TextStyle(color: Colors.white),
                    // helperText:
                    //     'includes capital letters,special charecters and numbers.',
                    // helperStyle: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  // maxLines: 1,
                  // maxLength: 20,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 10, color: Colors.white),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefix: Icon(
                      Icons.password,
                      color: Colors.white,
                    ),
                    labelText: 'Conform pasword',
                    labelStyle: TextStyle(color: Colors.white),
                    hintText: 'Conform password here',
                    hintStyle: TextStyle(color: Colors.white),
                    // helperText:
                    //     'includes capital letters,special charecters and numbers.',
                    // helperStyle: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                    child: InkWell(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Color.fromARGB(238, 30, 26, 25),
                    ),
                    height: 40,
                    width: 200,
                    child: Column(
                      children: [
                        // SizedBox(
                        //   height: 5,
                        // ),
                        Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => login(),
                          ));
                    },
                    child: Text(
                      'login now',
                      style: TextStyle(
                          color: const Color.fromARGB(255, 0, 131, 239)),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
