import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:myapp/temp/temp/auth/login_page.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
// import '../login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Registration',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Registration(title: 'User Registration'),
    );
  }
}

class Registration extends StatefulWidget {
  const Registration({super.key, required this.title});
  final String title;

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  final _formKey = GlobalKey<FormState>();
  File? uploadimage;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController postController = TextEditingController();
  TextEditingController pinController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool _isLoading = false;

  void _sendData() async {
    if (!_formKey.currentState!.validate()) return;

    String uname = nameController.text.trim();
    String email = emailController.text.trim();
    String contact = phoneController.text.trim();
    String place = placeController.text.trim();
    String post = postController.text.trim();
    String pin = pinController.text.trim();
    String district = districtController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (password != confirmPassword) {
      Fluttertoast.showToast(
        msg: "Passwords do not match!",
        toastLength: Toast.LENGTH_SHORT,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? "";

    final Uri uri = Uri.parse('$url/user_signup/');

    try {
      final response = await http.post(
        uri,
        body: {
          "user_name": uname,
          "user_email": email,
          "user_contact_no": contact,
          "user_place": place,
          "user_post": post,
          "user_pin": pin,
          "user_district": district,
          "password": password,
          "confirm_password": confirmPassword,
          "user_photo": photo,
        },
      );

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          Fluttertoast.showToast(
            msg: 'Registration Successful',
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => LoginPage(showLoginPage: () {}),
          //   ),
          // );
        } else {
          Fluttertoast.showToast(
            msg: 'Registration Failed',
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: 'Network Error',
          backgroundColor: Colors.orange,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: ${e.toString()}",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade300, Colors.deepOrange.shade700],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Create an Account",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (_selectedImage != null) ...{
                          InkWell(
                            child: Image.file(_selectedImage!, height: 400),
                            radius: 399,
                            onTap: _checkPermissionAndChooseImage,
                            // borderRadius: BorderRadius.all(Radius.circular(200)),
                          ),
                        } else ...{
                          // Image(image: NetworkImage(),height: 100, width: 70,fit: BoxFit.cover,),
                          InkWell(
                            onTap: _checkPermissionAndChooseImage,
                            child: Column(
                              children: [
                                Image(
                                  image: NetworkImage(
                                    'https://cdn.pixabay.com/photo/2017/11/10/05/24/select-2935439_1280.png',
                                  ),
                                  height: 200,
                                  width: 200,
                                ),
                                Text(
                                  'Select Image',
                                  style: TextStyle(color: Colors.cyan),
                                ),
                              ],
                            ),
                          ),
                        },

                        _buildTextField(nameController, "Full Name"),
                        _buildTextField(
                          emailController,
                          "Email",
                          isEmail: true,
                        ),
                        _buildTextField(
                          phoneController,
                          "Phone",
                          isNumber: true,
                        ),
                        _buildTextField(placeController, "Place"),
                        _buildTextField(postController, "Post"),
                        _buildTextField(
                          pinController,
                          "Pin Code",
                          isNumber: true,
                        ),
                        _buildTextField(districtController, "District"),
                        _buildTextField(
                          passwordController,
                          "Password",
                          isPassword: true,
                        ),
                        _buildTextField(
                          confirmPasswordController,
                          "Confirm Password",
                          isPassword: true,
                        ),

                        const SizedBox(height: 20),

                        _isLoading
                            ? CircularProgressIndicator()
                            : ElevatedButton(
                                onPressed: _sendData,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 40,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                        const SizedBox(height: 10),

                        TextButton(
                          onPressed: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) =>
                            //         MyLoginpagePage(title: "Login"),
                            //   ),
                            // );
                          },
                          child: Text(
                            "Already have an account? Login",
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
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

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
    bool isEmail = false,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: isNumber
            ? TextInputType.number
            : (isEmail ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.orange, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty)
            return "Please enter $label";
          if (isEmail && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value))
            return "Enter a valid email";
          if (isNumber && value.length < 10) return "Enter a valid number";
          return null;
        },
      ),
    );
  }

  File? _selectedImage;
  String? _encodedImage;
  Future<void> _chooseAndUploadImage() async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
        _encodedImage = base64Encode(_selectedImage!.readAsBytesSync());
        photo = _encodedImage.toString();
      });
    }
  }

  Future<void> _checkPermissionAndChooseImage() async {
    final PermissionStatus status = await Permission.mediaLibrary.request();
    if (status.isGranted) {
      _chooseAndUploadImage();
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: const Text('Permission Denied'),
          content: const Text(
            'Please go to app settings and grant permission to choose an image.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  String photo = '';
}

class LoginPage {}
