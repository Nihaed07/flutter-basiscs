// import 'dart:convert';
// import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:myapp/login.dart';
// // import 'package:myapp/temp/temp/auth/login_page.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Change Password',
//       theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: true),
//       home: const chagep(title: 'Change Password'),
//     );
//   }
// }

// class chagep extends StatefulWidget {
//   const chagep({super.key, required this.title});
//   final String title;

//   @override
//   State<chagep> createState() => _chagepState();
// }

// class _chagepState extends State<chagep> {
//   final _formKey = GlobalKey<FormState>();

//   TextEditingController currentPassword = TextEditingController();
//   TextEditingController newPassword = TextEditingController();
//   TextEditingController confirmPassword = TextEditingController();

//   bool _obscureCurrent = true;
//   bool _obscureNew = true;
//   bool _obscureConfirm = true;
//   bool _isLoading = false;

//   get Fluttertoast => null;

//   void _sendData() async {
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     SharedPreferences sh = await SharedPreferences.{get()}();
//     String url = sh.getString('url') ?? "";
//     String lid = sh.getString('lid') ?? "";

//     final urls = Uri.parse('$url/change_password_user/');

//     try {
//       final response = await http.post(
//         urls,
//         body: {
//           "lid": lid,
//           "current_password": currentPassword.text,
//           "new_password": newPassword.text,
//           "confirm_password": confirmPassword.text,
//         },
//       );

//       setState(() {
//         _isLoading = false;
//       });

//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Password changed successfully');
//           // Navigator.pushReplacement(
//           //   context
//           //   // MaterialPageRoute(
//           //   //   builder: (context) => LoginPage(showLoginPage: () {}),
//           //   // ),
//           // );
//           // ;
//         } else {
//           _showSnackBar('Incorrect current password', Colors.red);
//         }
//       } else {
//         _showSnackBar('Network error', Colors.orange);
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//       });
//       _showSnackBar(e.toString(), Colors.red);
//     }
//   }

//   void _showSnackBar(String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message, style: TextStyle(color: Colors.white)),
//         backgroundColor: color,
//         duration: Duration(seconds: 2),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text(widget.title, style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.white60, Colors.white60],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: Card(
//             elevation: 8,
//             margin: EdgeInsets.all(16),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: <Widget>[
//                     _buildPasswordField(
//                       controller: currentPassword,
//                       label: "Current Password",
//                       icon: Icons.lock_outline,
//                       obscureText: _obscureCurrent,
//                       toggle: () {
//                         setState(() {
//                           _obscureCurrent = !_obscureCurrent;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Enter current password';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 15),
//                     _buildPasswordField(
//                       controller: newPassword,
//                       label: "New Password",
//                       icon: Icons.lock_reset,
//                       obscureText: _obscureNew,
//                       toggle: () {
//                         setState(() {
//                           _obscureNew = !_obscureNew;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Enter new password';
//                         }
//                         if (value.length < 6) {
//                           return 'Password must be at least 6 characters';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 15),
//                     _buildPasswordField(
//                       controller: confirmPassword,
//                       label: "Confirm Password",
//                       icon: Icons.check_circle_outline,
//                       obscureText: _obscureConfirm,
//                       toggle: () {
//                         setState(() {
//                           _obscureConfirm = !_obscureConfirm;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Confirm your password';
//                         }
//                         if (value != newPassword.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 20),
//                     _isLoading
//                         ? CircularProgressIndicator()
//                         : ElevatedButton.icon(
//                             onPressed: _sendData,
//                             icon: Icon(Icons.lock_reset),
//                             label: Text("Change Password"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.orange,
//                               foregroundColor: Colors.white,
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 30,
//                                 vertical: 12,
//                               ),
//                               textStyle: TextStyle(fontSize: 16),
//                             ),
//                           ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPasswordField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     required bool obscureText,
//     required VoidCallback toggle,
//     required String? Function(String?) validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon, color: Colors.orange),
//         suffixIcon: IconButton(
//           icon: Icon(
//             obscureText ? Icons.visibility_off : Icons.visibility,
//             color: Colors.grey,
//           ),
//           onPressed: toggle,
//         ),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
//         filled: true,
//         fillColor: Colors.grey.shade100,
//       ),
//       validator: validator,
//     );
//   }
// }

// class LoginPage {
// }

// class SharedPreferences {
//   static get () => null;

//   getString(String s) {}
// }




import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Change Password',
      theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: true),
      home: const ChangePasswordPage(title: 'Change Password'),
    );
  }
}

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key, required this.title});
  final String title;

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController currentPassword = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  Future<void> _sendData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url') ?? "";
    String lid = sh.getString('lid') ?? "";

    if (url.isEmpty) {
      _showSnackBar('Server URL not found in SharedPreferences', Colors.red);
      setState(() => _isLoading = false);
      return;
    }

    final Uri urls = Uri.parse('$url/change_password_user/');

    try {
      final response = await http.post(
        urls,
        body: {
          "lid": lid,
          "current_password": currentPassword.text,
          "new_password": newPassword.text,
          "confirm_password": confirmPassword.text,
        },
      );

      setState(() => _isLoading = false);

      if (response.statusCode == 200) {
        final Map<String, dynamic> res = jsonDecode(response.body);
        if (res['status'] == 'ok') {
          Fluttertoast.showToast(msg: 'Password changed successfully');
          Navigator.pop(context);
        } else {
          _showSnackBar('Incorrect current password', Colors.red);
        }
      } else {
        _showSnackBar('Network error', Colors.orange);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      _showSnackBar('Error: $e', Colors.red);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white60, Colors.white60],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 8,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _buildPasswordField(
                      controller: currentPassword,
                      label: "Current Password",
                      icon: Icons.lock_outline,
                      obscureText: _obscureCurrent,
                      toggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter current password'
                          : null,
                    ),
                    const SizedBox(height: 15),
                    _buildPasswordField(
                      controller: newPassword,
                      label: "New Password",
                      icon: Icons.lock_reset,
                      obscureText: _obscureNew,
                      toggle: () => setState(() => _obscureNew = !_obscureNew),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter new password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),
                    _buildPasswordField(
                      controller: confirmPassword,
                      label: "Confirm Password",
                      icon: Icons.check_circle_outline,
                      obscureText: _obscureConfirm,
                      toggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Confirm your password';
                        }
                        if (value != newPassword.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    _isLoading
                        ? const CircularProgressIndicator()
                        : ElevatedButton.icon(
                            onPressed: _sendData,
                            icon: const Icon(Icons.lock_reset),
                            label: const Text("Change Password"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 12,
                              ),
                              textStyle: const TextStyle(fontSize: 16),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool obscureText,
    required VoidCallback toggle,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.orange),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: toggle,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        filled: true,
        fillColor: Colors.grey.shade100,
      ),
      validator: validator,
    );
  }
}
