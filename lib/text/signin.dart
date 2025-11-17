import 'package:demo/stack/ds.dart';
import 'package:demo/text/signup.dart';
import 'package:flutter/material.dart';


class signin extends StatefulWidget {
  const signin({super.key});

  @override
  State<signin> createState() => _signinState();
}

class _signinState extends State<signin> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                      'assets/images/Free Stock Photos, PNGs, Templates & Mockups _ rawpixel.jpg'),
                  fit: BoxFit.cover),
              color: Colors.black),
          height: double.infinity,
          width: 500,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.only(right: 5),
                child: Container(
                  height: 593,
                  width: 358,
                  color: Color.fromARGB(21, 255, 255, 255),
                  child: Center(
                    child: Form(
                      key: formkey,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 40),
                            child: Text(
                              'Sign in',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 50),
                            ),
                          ),
                          SizedBox(
                            height: 120,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 30, right: 30),
                            child: TextFormField(
                              controller: emailController,
                              validator: (value) {
                                final val = RegExp(
                                    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$");
                                if (value == null || value.isEmpty) {
                                  return ('Please enter your email');
                                } else if (!val.hasMatch(value)) {
                                  return ('invalid E-mail');
                                }
                              },
                              style: TextStyle(color: Colors.white),
                              cursorColor: Colors.white,
                              decoration: InputDecoration(
                                // fillColor: Colors.white,
                                prefix: Icon(
                                  Icons.email_outlined,
                                  color: Colors.white,
                                ),
                                labelText: 'username',
                                labelStyle: TextStyle(color: Colors.white),
                                hintText: 'Enter your e-mail',
                                hintStyle: TextStyle(color: Colors.white),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                iconColor: Colors.white,
                                prefixIconColor: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 30, right: 30),
                            child: TextFormField(
                              controller: passwordController,
                              validator: (value) {
                                final val = RegExp(
                                    r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()_+])[A-Za-z\d!@#$%^&*()_+]{8,}$");
                                if (value == null || value.isEmpty) {
                                  return ('Please enter your password');
                                } else if (!val.hasMatch(value)) {
                                  return ('invalid Password');
                                }
                              },
                              style: TextStyle(color: Colors.white),
                              cursorColor: Colors.white,
                              decoration: InputDecoration(
                                prefix: Icon(
                                  Icons.password,
                                  color: Colors.white,
                                ),
                                labelText: 'password',
                                labelStyle: TextStyle(color: Colors.white),
                                hintText: 'Enter you password',
                                hintStyle: TextStyle(color: Colors.white),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                iconColor: Colors.white,
                                prefixIconColor: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 100),
                                child: Text(
                                  "New user huh?",
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.white),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => signup(),
                                      ));
                                },
                                child: Text(
                                  "sign up",
                                  style: TextStyle(
                                      color: Color.fromARGB(255, 0, 216, 254)),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          InkWell(
                            onTap: () {
                              // if (emailController.text.isEmpty ||
                              //     passwordController.text.isEmpty) {
                              //   ScaffoldMessenger.of(context)
                              //       .showSnackBar(SnackBar(
                              //     behavior: SnackBarBehavior.floating,
                              //     margin: EdgeInsets.symmetric(
                              //       vertical: 50,
                              //       horizontal: 20,
                              //     ),
                              //     shape: RoundedRectangleBorder(
                              //       borderRadius: BorderRadius.circular(50),
                              //     ),
                              //     backgroundColor: Colors.red,
                              //     content: Text(
                              //       textAlign: TextAlign.center,
                              //       'Enter your email and password',
                              //     ),
                              //   ));
                              // } else if (!emailController.text
                              //     .contains('@gmail.com')) {
                              //   ScaffoldMessenger.of(context)
                              //       .showSnackBar(SnackBar(
                              //     behavior: SnackBarBehavior.floating,
                              //     margin: EdgeInsets.symmetric(
                              //       vertical: 50,
                              //       horizontal: 20,
                              //     ),
                              //     shape: RoundedRectangleBorder(
                              //       borderRadius: BorderRadius.circular(50),
                              //     ),
                              //     backgroundColor: Colors.red,
                              //     content: Text(
                              //       textAlign: TextAlign.center,
                              //       'Invalid email',
                              //     ),
                              //   ));
                              // } else {
                              //
                             if(formkey.currentState!.validate()){
                               Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => ds()),
                              );
                             }
                              // }
                            },
                            child: Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color.fromARGB(88, 255, 255, 255),
                                ),
                                height: 40,
                                width: 150,
                                child: Center(
                                  child: Text(
                                    'Sign in',
                                    style: TextStyle(
                                        color: Color.fromARGB(218, 255, 255, 255),
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
