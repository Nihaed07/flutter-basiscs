import 'package:demo/10-11-25/customsame.dart';
import 'package:demo/text/signup.dart';
import 'package:flutter/material.dart';
// import 'package:new_idea/10-11-2025/widgets/login_custom_widgets.dart';
// import 'package:new_idea/auth/signup.dart';

class CustomLogin extends StatelessWidget {
  CustomLogin({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Login Page',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              // customFieldS(label: 'Email'),
              CustomTextField(controller: emailController, label: 'Email'),
              SizedBox(height: 20),
              // customFieldS(label: 'Password', obscure: true),
              CustomTextField(
                controller: passwordController,
                label: 'Password',
                obscure: true,
              ),
              SizedBox(height: 20),
              CustomButton(text: 'Login', onTap: () {}),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  // Navigate to signup page
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => signup()),
                  );
                },
                child: Text('Don\'t have an account? Sign up'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customFieldS({String? label, bool obscure = false}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey[400],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide.none,
        ),
      ),
      obscureText: obscure,
    );
  }
}
