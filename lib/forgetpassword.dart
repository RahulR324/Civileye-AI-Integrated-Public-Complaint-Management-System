// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'homepage.dart';
//
// void main() {
//   runApp(const forgotpassword());
// }
//
// class forgotpassword extends StatelessWidget {
//   const forgotpassword({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Forgot Password',
//       home: forgot_password(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class forgot_password extends StatefulWidget {
//   const forgot_password({super.key});
//
//   @override
//   State<forgot_password> createState() => _forgot_passwordState();
// }
//
// class _forgot_passwordState extends State<forgot_password> {
//   final TextEditingController email = TextEditingController();
//
//   Future<void> sendData() async {
//     String femail = email.text.trim();
//     if (femail.isEmpty || !femail.contains('@')) {
//       Fluttertoast.showToast(msg: 'Enter a valid email');
//       return;
//     }
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url') ?? '';
//     final urls = Uri.parse('$url/myapp/android_forget_password_post/');
//
//     try {
//       final response = await http.post(urls, body: {
//         'email': femail,
//       });
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         String status = data['status'];
//
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Password sent to email');
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const homepage()),
//           );
//         } else {
//           Fluttertoast.showToast(msg: 'Email not found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Server error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error: ${e.toString()}');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Forgot Password'),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               'Enter your registered email address',
//               style: TextStyle(fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: email,
//               decoration: const InputDecoration(
//                 labelText: 'Email',
//                 prefixIcon: Icon(Icons.email),
//                 border: OutlineInputBorder(),
//               ),
//               keyboardType: TextInputType.emailAddress,
//             ),
//             const SizedBox(height: 20),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: sendData,
//                 child: const Text('Send Password'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'homepage.dart';
import 'login.dart';

void main() {
  runApp(const forgotpassword());
}

class forgotpassword extends StatelessWidget {
  const forgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Forgot Password',
      debugShowCheckedModeBanner: false,
      home: forgot_password(),
    );
  }
}

class forgot_password extends StatefulWidget {
  const forgot_password({super.key});

  @override
  State<forgot_password> createState() => _forgot_passwordState();
}

class _forgot_passwordState extends State<forgot_password> {
  final TextEditingController email = TextEditingController();
  bool _isLoading = false;

  Future<void> sendData() async {
    String femail = email.text.trim();

    if (femail.isEmpty) {
      Fluttertoast.showToast(msg: 'Please enter your email');
      return;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(femail)) {
      Fluttertoast.showToast(msg: 'Please enter a valid email address');
      return;
    }

    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';
      final urls = Uri.parse('$url/android_forget_password_post/');

      final response = await http.post(urls, body: {'email': femail});

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        String status = data['status'];

        if (status == 'ok') {
          Fluttertoast.showToast(
            msg: 'Password recovery link sent to your email',
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const login()),
          );
        } else {
          Fluttertoast.showToast(msg: 'Email not found in our records');
        }
      } else {
        Fluttertoast.showToast(msg: 'Server error. Please try again later');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Connection error');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Forgot Password'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1e3c72),
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                "Reset your password",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1e3c72),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "We'll send a password recovery link to your registered email address.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 60),

              // Email field
              TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: 'Registered Email',
                  labelStyle: const TextStyle(
                    color: Color(0xFF2a5298),
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF1e3c72)),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Colors.grey, width: 0.6),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFF00b4db), width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                ),
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 48),

              // Submit button
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : sendData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00b4db),
                    foregroundColor: Colors.white,
                    elevation: 8,
                    shadowColor: const Color(0xFF00b4db).withOpacity(0.35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                    height: 26,
                    width: 26,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 3,
                    ),
                  )
                      : const Text(
                    "Send Recovery password",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Optional help text
              Center(
                child: Text(
                  "Make sure you're using the email you registered with.",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}