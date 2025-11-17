import 'package:demo/text/register.dart';
import 'package:flutter/material.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            // border: Border.all(width: 10),
            // borderRadius: BorderRadius.circular(20),
            color: Color.fromARGB(238, 30, 26, 25),
          ),
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(
                height: 50,
              ),
              Icon(
                Icons.lock,
                color: Colors.white,
                size: 150,
              ),
              SizedBox(
                height: 60,
              ),
              SelectableText(
                "Welcome back you've been miseed!",
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                      prefix: Icon(
                        Icons.email,
                        color: Colors.white,
                      ),
                      labelText: 'Email',
                      labelStyle: TextStyle(color: Colors.white),
                      hintText: 'type here',
                      hintStyle: TextStyle(color: Colors.white),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 30),
                        borderRadius: BorderRadius.circular(15),
                      )),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                      prefix: Icon(
                        Icons.password,
                        color: Colors.white,
                      ),
                      labelText: 'Password',
                      labelStyle: TextStyle(color: Colors.white),
                      hintText: 'type here',
                      hintStyle: TextStyle(color: Colors.white),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 30),
                        borderRadius: BorderRadius.circular(15),
                      )),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: InkWell(
                      onTap: () {},
                      child: Text(
                        'Forget password ?',
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
              // Container(
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(20),
              //     color: Colors.white,
              //   ),
              //   height: 40,
              //   width: 120,
              //   // child: Center(
              //   //   child: InkWell(
              //   //     onTap: () {},
              //   //     child: Text(
              //   //       'Sign in',
              //   //       style: TextStyle(
              //   //           color: Color.fromARGB(238, 30, 26, 25), fontSize: 18),
              //   //     ),
              //   //   ),
              //   // ),
              // ),
              SizedBox(
                height: 60,
                width: 200,
                child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.login),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white),
                    label: Text('Sign in')),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(
                      child: Divider(
                    color: Colors.white,
                    thickness: 0.5,
                  )),
                  Center(
                    child: Text(
                      '  Or continue with  ',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Expanded(
                      child: Divider(
                    color: Colors.white,
                    thickness: 0.5,
                  )),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage('assets/images/google.jpg')),
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      height: 70,
                      width: 70,
                    ),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 40,
                      ),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/images/apple.png'),
                                fit: BoxFit.cover),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          height: 70,
                          width: 70,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // SizedBox(
                  //   width: 70,
                  // ),
                  Center(
                    child: Text(
                      'Not a member?',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => register(),
                          ));
                    },
                    child: Text(
                      "Register now",
                      style: TextStyle(color: Colors.blue),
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
