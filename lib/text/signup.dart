import 'package:demo/text/signin.dart';
import 'package:flutter/material.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController conformpasswordController = TextEditingController();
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
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 40),
                          child: SelectableText(
                            'Sign up',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 50),
                          ),
                        ),
                        SizedBox(
                          height: 80,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30, right: 30),
                          child: TextFormField(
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
                            controller: emailController,
                            validator: (value) {
                              if (value == null    || value.isEmpty) {
                                return 'Please enter your email';
                              } else if (!value.contains('@')) {
                                return 'Please enter a valid email address using @';
                              }
                              decoration:
                              InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                                hintText: 'Email',
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30, right: 30),
                          child: TextFormField(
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
                              controller: passwordController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your password';
                                } else if (value.length < 6) {
                                  return 'Password must be at least 6 characters long';
                                }
                              }),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30, right: 30),
                          child: TextFormField(
                              style: TextStyle(color: Colors.white),
                              cursorColor: Colors.white,
                              decoration: InputDecoration(
                                prefix: Icon(
                                  Icons.password,
                                  color: Colors.white,
                                ),
                                labelText: 'conform password',
                                labelStyle: TextStyle(color: Colors.white),
                                hintText: 'Re-enter you password',
                                hintStyle: TextStyle(color: Colors.white),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20)),
                                iconColor: Colors.white,
                                prefixIconColor: Colors.white,
                              ),
                              controller: conformpasswordController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please confirm your password';
                                } else if (value != passwordController.text) {
                                  return 'Passwords do not match';
                                }
                              }),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 75),
                              child: Text(
                                "Already have aaccount ?",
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
                                      builder: (context) => signin(),
                                    ));
                              },
                              child: Text(
                                "sign in",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 0, 216, 254)),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        InkWell(
                            onTap: () {
                              if (emailController.text.isEmpty ||
                                  passwordController.text.isEmpty) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  // content: ('required email and password'),
                                  behavior: SnackBarBehavior.floating,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 30),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    textAlign: TextAlign.center,
                                    'Enter your email and password',
                                  ),
                                ));
                              } else if (!emailController.text
                                  .contains('@gmail.com')) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  // content: ('required email and password'),
                                  behavior: SnackBarBehavior.floating,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 30),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    textAlign: TextAlign.center,
                                    'Invalid email',
                                  ),
                                ));
                              } else if (passwordController.text.trim() !=
                                  conformpasswordController.text.trim()) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  // content: ('required email and password'),
                                  behavior: SnackBarBehavior.floating,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 30),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    textAlign: TextAlign.center,
                                    'Password does not match',
                                  ),
                                ));
                              } else if (emailController.text.isNotEmpty &&
                                  passwordController.text.isNotEmpty &&
                                  conformpasswordController.text.isNotEmpty)
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => signin(),
                                    ));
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
                                    'Sign up',
                                    style: TextStyle(
                                        color:
                                            Color.fromARGB(218, 255, 255, 255),
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ))
                      ],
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
