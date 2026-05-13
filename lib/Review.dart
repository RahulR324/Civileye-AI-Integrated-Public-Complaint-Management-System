// // // import 'dart:convert';
// // // import 'dart:io';
// // // import 'package:flutter/material.dart';
// // // import 'package:fluttertoast/fluttertoast.dart';
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:image_picker/image_picker.dart';
// // //
// // //
// // //
// // // void main() {
// // //   runApp( MyAddUserPage(title: '',));
// // // }
// // //
// // // class MyAddUserPage extends StatefulWidget {
// // //   const MyAddUserPage({super.key, required this.title});
// // //
// // //   final String title;
// // //   @override
// // //   State<MyAddUserPage> createState() => _MyAddUserPageState();
// // //
// // // }
// // // class _MyAddUserPageState extends State<MyAddUserPage> {
// // //
// // //   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
// // //   final TextEditingController _nametextController = TextEditingController();
// // //   final TextEditingController _emailtextController = TextEditingController();
// // //   final TextEditingController _phonenotextController = TextEditingController();
// // //   final TextEditingController _placetextController = TextEditingController();
// // //   final TextEditingController _citytextController = TextEditingController();
// // //   final TextEditingController _statetextController = TextEditingController();
// // //   final TextEditingController _passwordtextController = TextEditingController();
// // //   String gender='';
// // //
// // //   File? _selectedImage;
// // //   Future<void> _chooseImage() async {
// // //     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
// // //     if (pickedFile != null) {
// // //       setState(() {
// // //         _selectedImage = File(pickedFile.path);
// // //       });
// // //     }
// // //     else {
// // //       Fluttertoast.showToast(msg: "No image selected");
// // //     }
// // //   }
// // //
// // //   Future<void> _sendData() async {
// // //     String name = _nametextController.text;
// // //     String email = _emailtextController.text;
// // //     String phone = _phonenotextController.text;
// // //     String place=_placetextController.text;
// // //     String city=_citytextController.text;
// // //     String state=_statetextController.text;
// // //     String password=_passwordtextController.text;
// // //
// // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // //     String? url = sh.getString('url');
// // //
// // //     if (url == null) {
// // //       Fluttertoast.showToast(msg: "Server URL not found.");
// // //       return;
// // //     }
// // //
// // //     final uri = Uri.parse('$url/user_registration/');
// // //     var request = http.MultipartRequest('POST', uri);
// // //     request.fields['name'] = name;
// // //     request.fields['email'] = email;
// // //     request.fields['phone'] = phone;
// // //     request.fields['place'] = place;
// // //     request.fields['city'] = city;
// // //     request.fields['state'] = state;
// // //     request.fields['password'] = password;
// // //     request.fields['gender'] = gender;
// // //
// // //     if (_selectedImage != null) {
// // //       request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
// // //     }
// // //
// // //     try {
// // //       var response = await request.send();
// // //       var respStr = await response.stream.bytesToString();
// // //       var data = jsonDecode(respStr);
// // //
// // //       if (response.statusCode == 200 && data['status'] == 'ok') {
// // //         Fluttertoast.showToast(msg: "Submitted successfully.");
// // //       } else {
// // //         Fluttertoast.showToast(msg: "Submission failed.");
// // //       }
// // //     } catch (e) {
// // //       Fluttertoast.showToast(msg: "Error: $e");
// // //     }
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return WillPopScope(
// // //       onWillPop: () async {
// // //         // Navigator.pushReplacement(
// // //         //   context,
// // //         //   MaterialPageRoute(builder: (context) => const BankingDashboard()),
// // //         // );
// // //         return false;
// // //       },
// // //       child: Scaffold(
// // //         appBar: AppBar(
// // //           title: Text(widget.title),
// // //           centerTitle: true,
// // //           backgroundColor: Theme.of(context).colorScheme.primary,
// // //           foregroundColor: Colors.white,
// // //         ),
// // //         body: SingleChildScrollView(
// // //           padding: const EdgeInsets.all(16),
// // //           child: Form(
// // //             key: _formKey,
// // //             child: Column(
// // //               children: [
// // //                 _selectedImage != null
// // //                     ? Image.file(_selectedImage!, height: 150)
// // //                     : const Text("No Image Selected"),
// // //                 const SizedBox(height: 10),
// // //                 ElevatedButton(
// // //                   onPressed: _chooseImage,
// // //                   child: const Text("Choose Image"),
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _nametextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your Name',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //
// // //                 ),
// // //                 const SizedBox(height: 10),
// // //                 TextFormField(
// // //                   controller: _emailtextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your Email',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //                   keyboardType: TextInputType.emailAddress,
// // //                   validator: (value) {
// // //                     if (value == null || value.trim().isEmpty) {
// // //                       return 'Email is required';
// // //                     }
// // //                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
// // //                       return 'Enter a valid email';
// // //                     }
// // //                     return null;
// // //                   },
// // //                 ),
// // //                 const SizedBox(height: 10),
// // //                 TextFormField(
// // //                   controller: _phonenotextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your Phone Number',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //                   keyboardType: TextInputType.phone,
// // //                   validator: (value) {
// // //                     if (value == null || value.trim().isEmpty) {
// // //                       return 'Phone number is required';
// // //                     }
// // //                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
// // //                       return 'Enter a valid 10-digit phone number';
// // //                     }
// // //                     return null;
// // //                   },
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //                 Row(
// // //                   children: [
// // //                     Text('gender :'),
// // //                     Text('male'),
// // //                     Radio(value: 'male', groupValue: gender, onChanged: (value){
// // //                       setState(() {
// // //                         gender=value!;
// // //                       });
// // //                     }),
// // //                     Text('Female'),
// // //                     Radio(value: 'Female', groupValue: gender, onChanged: (value){
// // //                       setState(() {
// // //                         gender=value!;
// // //                       });
// // //                     }),
// // //                     Text('Other'),
// // //                     Radio(value: 'Other', groupValue: gender, onChanged: (value){
// // //                       setState(() {
// // //                         gender=value!;
// // //                       });
// // //                     }),
// // //                   ],
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _placetextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your Place',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _statetextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your State',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //
// // //                 ),
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _citytextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your City',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //
// // //                 ),
// // //
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _passwordtextController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter Your Password',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //
// // //                 ),
// // //                 ElevatedButton(
// // //                   onPressed: () {
// // //                     if (_formKey.currentState!.validate()) {
// // //                       _sendData();
// // //                     } else {
// // //                       Fluttertoast.showToast(msg: "Please fix errors in the form");
// // //                     }
// // //                   },
// // //                   child: const Text("Submit"),
// // //                   style: ElevatedButton.styleFrom(
// // //                     minimumSize: const Size.fromHeight(50),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// //
// //
// // // import 'dart:convert';
// // // import 'dart:io';
// // // import 'package:civileye/login.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:fluttertoast/fluttertoast.dart';
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:image_picker/image_picker.dart';
// // // import 'package:location/location.dart' as loc;
// // // import 'package:geocoding/geocoding.dart';
// // // import 'package:location/location.dart';
// // //
// // // import 'homepage.dart';
// // //
// // // void main() {
// // //   runApp(const ReviewPage(title: 'Review Page'));
// // // }
// // //
// // // class ReviewPage extends StatefulWidget {
// // //   const ReviewPage({super.key, required this.title});
// // //
// // //   final String title;
// // //   @override
// // //   State<ReviewPage> createState() => _ReviewPageState();
// // // }
// // //
// // // class _ReviewPageState extends State<ReviewPage> {
// // //   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
// // //   final TextEditingController _reviewController = TextEditingController();
// // //   final TextEditingController _ratingController = TextEditingController();
// // //
// // //
// // //
// // //   Future<void> _sendData() async {
// // //
// // //
// // //     String review = _reviewController.text;
// // //     String rating = _ratingController.text;
// // //
// // //
// // //
// // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // //     String? url = sh.getString('url');
// // //     String? lid = sh.getString('lid');
// // //
// // //     if (url == null) {
// // //       Fluttertoast.showToast(msg: "Server URL not found.");
// // //       return;
// // //     }
// // //
// // //     final uri = Uri.parse('$url/sendreview/');
// // //     var request = http.MultipartRequest('POST', uri);
// // //     request.fields['lid'] = lid!;
// // //     request.fields['review'] = review;
// // //     request.fields['rating'] = rating;
// // //
// // //
// // //
// // //
// // //     try {
// // //       var response = await request.send();
// // //       var respStr = await response.stream.bytesToString();
// // //       var data = jsonDecode(respStr);
// // //
// // //       if (response.statusCode == 200 && data['status'] == 'ok') {
// // //         Fluttertoast.showToast(msg: "Submitted successfully.");
// // //         Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
// // //
// // //
// // //       } else {
// // //         Fluttertoast.showToast(msg: "Submission failed.");
// // //       }
// // //     } catch (e) {
// // //       Fluttertoast.showToast(msg: "Error: $e");
// // //     }
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return WillPopScope(
// // //       onWillPop: () async {
// // //         Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
// // //         return true;
// // //       },
// // //       child: Scaffold(
// // //         appBar: AppBar(
// // //           title: Text('Review'),
// // //           centerTitle: true,
// // //           backgroundColor: Theme.of(context).colorScheme.primary,
// // //           foregroundColor: Colors.white,
// // //         ),
// // //         body: SingleChildScrollView(
// // //           padding: const EdgeInsets.all(16),
// // //           child: Form(
// // //             key: _formKey,
// // //             child: Column(
// // //               children: [
// // //
// // //
// // //                 const SizedBox(height: 20),
// // //                 TextFormField(
// // //                   controller: _reviewController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter the review',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //                   validator: (value) {
// // //                     if (value == null || value.trim().isEmpty) {
// // //                       return 'Review is required';
// // //                     }
// // //                     return null;
// // //                   },
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //                 TextFormField(
// // //                   controller: _ratingController,
// // //                   decoration: const InputDecoration(
// // //                     labelText: 'Enter the rating',
// // //                     border: OutlineInputBorder(),
// // //                   ),
// // //                   validator: (value) {
// // //                     if (value == null || value.trim().isEmpty) {
// // //                       return 'rating is required';
// // //                     }
// // //                     return null;
// // //                   },
// // //                 ),
// // //                 const SizedBox(height: 30),
// // //                 ElevatedButton(
// // //                   onPressed: () {
// // //                     if (_formKey.currentState!.validate()) {
// // //                       _sendData();
// // //                       // Fluttertoast.showToast(msg: "msg");
// // //                     } else {
// // //                       Fluttertoast.showToast(msg: "Please fix errors in the form");
// // //                     }
// // //                   },
// // //                   style: ElevatedButton.styleFrom(
// // //                     minimumSize: const Size.fromHeight(50),
// // //                   ),
// // //                   child: const Text("Submit"),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'dart:convert';
// // import 'package:civileye/login.dart';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// //
// // import 'homepage.dart';
// //
// // void main() {
// //   runApp(const ReviewPage(title: 'Review Page'));
// // }
// //
// // class ReviewPage extends StatefulWidget {
// //   const ReviewPage({super.key, required this.title});
// //
// //   final String title;
// //
// //   @override
// //   State<ReviewPage> createState() => _ReviewPageState();
// // }
// //
// // class _ReviewPageState extends State<ReviewPage> {
// //   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
// //   final TextEditingController _reviewController = TextEditingController();
// //
// //   double _rating = 0.0; // ⭐ rating value
// //
// //   Future<void> _sendData() async {
// //     if (_rating == 0) {
// //       Fluttertoast.showToast(msg: "Please select a rating");
// //       return;
// //     }
// //
// //     String review = _reviewController.text;
// //     String rating = _rating.toString();
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String? url = sh.getString('url');
// //     String? lid = sh.getString('lid');
// //
// //     if (url == null || lid == null) {
// //       Fluttertoast.showToast(msg: "Server URL or Login ID missing");
// //       return;
// //     }
// //
// //     final uri = Uri.parse('$url/sendreview/');
// //     var request = http.MultipartRequest('POST', uri);
// //     request.fields['lid'] = lid;
// //     request.fields['review'] = review;
// //     request.fields['rating'] = rating;
// //
// //     try {
// //       var response = await request.send();
// //       var respStr = await response.stream.bytesToString();
// //       var data = jsonDecode(respStr);
// //
// //       if (response.statusCode == 200 && data['status'] == 'ok') {
// //         Fluttertoast.showToast(msg: "Submitted successfully");
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (context) => homepage()),
// //         );
// //       } else {
// //         Fluttertoast.showToast(msg: "Submission failed");
// //       }
// //     } catch (e) {
// //       Fluttertoast.showToast(msg: "Error: $e");
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return WillPopScope(
// //       onWillPop: () async {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (context) => homepage()),
// //         );
// //         return true;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: const Text('Review'),
// //           centerTitle: true,
// //           backgroundColor: Theme.of(context).colorScheme.primary,
// //           foregroundColor: Colors.white,
// //         ),
// //         body: SingleChildScrollView(
// //           padding: const EdgeInsets.all(16),
// //           child: Form(
// //             key: _formKey,
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 /// Review text
// //                 TextFormField(
// //                   controller: _reviewController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter the review',
// //                     border: OutlineInputBorder(),
// //                   ),
// //                   validator: (value) {
// //                     if (value == null || value.trim().isEmpty) {
// //                       return 'Review is required';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //
// //                 const SizedBox(height: 30),
// //
// //                 /// Rating bar
// //                 const Text(
// //                   "Rate Us",
// //                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //                 ),
// //                 const SizedBox(height: 10),
// //
// //                 RatingBar.builder(
// //                   initialRating: 0,
// //                   minRating: 1,
// //                   allowHalfRating: true,
// //                   itemCount: 5,
// //                   itemSize: 40,
// //                   itemPadding: const EdgeInsets.symmetric(horizontal: 4),
// //                   itemBuilder: (context, _) => const Icon(
// //                     Icons.star,
// //                     color: Colors.amber,
// //                   ),
// //                   onRatingUpdate: (rating) {
// //                     _rating = rating;
// //                   },
// //                 ),
// //
// //                 const SizedBox(height: 40),
// //
// //                 /// Submit button
// //                 ElevatedButton(
// //                   onPressed: () {
// //                     if (_formKey.currentState!.validate()) {
// //                       _sendData();
// //                     } else {
// //                       Fluttertoast.showToast(
// //                           msg: "Please fix errors in the form");
// //                     }
// //                   },
// //                   style: ElevatedButton.styleFrom(
// //                     minimumSize: const Size.fromHeight(50),
// //                   ),
// //                   child: const Text("Submit"),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
// import 'dart:convert';
// import 'package:civileye/login.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
//
// import 'homepage.dart';
//
// void main() {
//   runApp(const ReviewPage(title: 'Review Page'));
// }
//
// class ReviewPage extends StatefulWidget {
//   const ReviewPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ReviewPage> createState() => _ReviewPageState();
// }
//
// class _ReviewPageState extends State<ReviewPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _reviewController = TextEditingController();
//
//   double _rating = 0.0;
//   bool _isSubmitting = false;
//
//   Future<void> _sendData() async {
//     if (_rating == 0) {
//       Fluttertoast.showToast(msg: "Please select a rating");
//       return;
//     }
//
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }
//
//     setState(() => _isSubmitting = true);
//
//     String review = _reviewController.text.trim();
//     String rating = _rating.toString();
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid');
//
//     if (url == null || lid == null) {
//       Fluttertoast.showToast(msg: "Session error. Please login again");
//       setState(() => _isSubmitting = false);
//       return;
//     }
//
//     final uri = Uri.parse('$url/sendreview/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['lid'] = lid;
//     request.fields['review'] = review;
//     request.fields['rating'] = rating;
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(
//           msg: "Thank you! Review submitted successfully",
//           backgroundColor: Colors.green,
//           textColor: Colors.white,
//         );
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => const homepage()),
//               (route) => false,
//         );
//       } else {
//         Fluttertoast.showToast(msg: "Failed to submit review");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Network error. Please try again");
//     } finally {
//       setState(() => _isSubmitting = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => const homepage()),
//               (route) => false,
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF8F9FA),
//         appBar: AppBar(
//           title: const Text('Submit Review'),
//           centerTitle: true,
//           backgroundColor: const Color(0xFF1e3c72),
//           foregroundColor: Colors.white,
//           elevation: 0,
//           flexibleSpace: Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//         ),
//         body: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 40.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header
//                 const Text(
//                   'We value your feedback',
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF1e3c72),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'Your review helps us improve the service and assist the community better.',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey[700],
//                     height: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 50),
//
//                 // Rating Section
//                 Center(
//                   child: Column(
//                     children: [
//                       const Text(
//                         'How was your experience?',
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xFF1e3c72),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       RatingBar.builder(
//                         initialRating: 0,
//                         minRating: 1,
//                         direction: Axis.horizontal,
//                         allowHalfRating: true,
//                         itemCount: 5,
//                         itemSize: 50,
//                         itemPadding: const EdgeInsets.symmetric(horizontal: 8),
//                         itemBuilder: (context, _) => const Icon(
//                           Icons.star_rounded,
//                           color: Colors.amber,
//                         ),
//                         onRatingUpdate: (rating) {
//                           setState(() => _rating = rating);
//                         },
//                         glowColor: Colors.amber.withOpacity(0.3),
//                         unratedColor: Colors.grey[300],
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         _rating == 0
//                             ? 'Tap a star to rate'
//                             : '${_rating.toStringAsFixed(1)} / 5.0',
//                         style: TextStyle(
//                           fontSize: 18,
//                           color: _rating == 0 ? Colors.grey[600] : const Color(0xFF1e3c72),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 60),
//
//                 // Review Text Field
//                 TextFormField(
//                   controller: _reviewController,
//                   maxLines: 6,
//                   decoration: InputDecoration(
//                     labelText: 'Write your review',
//                     hintText: 'Share your thoughts, suggestions, or experience...',
//                     labelStyle: const TextStyle(
//                       color: Color(0xFF1e3c72),
//                       fontWeight: FontWeight.w600,
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(24),
//                       borderSide: BorderSide.none,
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(24),
//                       borderSide: const BorderSide(color: Colors.grey, width: 0.5),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(24),
//                       borderSide: const BorderSide(color: Color(0xFF00b4db), width: 2),
//                     ),
//                     contentPadding: const EdgeInsets.all(24),
//                   ),
//                   style: const TextStyle(fontSize: 16),
//                 ),
//
//                 const SizedBox(height: 60),
//
//                 // Submit Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 60,
//                   child: ElevatedButton(
//                     onPressed:(){ _sendData();},
//                     // onPressed: _isSubmitting ? null : _sendData,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF00b4db),
//                       foregroundColor: Colors.white,
//                       elevation: 10,
//                       shadowColor: const Color(0xFF00b4db).withOpacity(0.4),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     child: _isSubmitting
//                         ? const SizedBox(
//                       height: 28,
//                       width: 28,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 3,
//                       ),
//                     )
//                         : const Text(
//                       'Submit Review',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:civileye/login.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'homepage.dart';

void main() {
  runApp(const ReviewPage(title: 'Review Page'));
}

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key, required this.title});

  final String title;

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _reviewController = TextEditingController();

  double _rating = 0.0;
  bool _isSubmitting = false;

  Future<void> _sendData() async {
    if (_rating == 0) {
      Fluttertoast.showToast(msg: "Please select a rating");
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isSubmitting = true);

    String review = _reviewController.text.trim();
    String rating = _rating.toString();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null || lid == null) {
      Fluttertoast.showToast(msg: "Session error. Please login again");
      setState(() => _isSubmitting = false);
      return;
    }

    final uri = Uri.parse('$url/sendreview/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid'] = lid;
    request.fields['review'] = review;
    request.fields['rating'] = rating;

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(
          msg: "Thank you! Review submitted successfully",
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const homepage()),
              (route) => false,
        );
      } else {
        Fluttertoast.showToast(msg: "Failed to submit review");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Network error. Please try again");
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const homepage()),
              (route) => false,
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          title: const Text('Review'),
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
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'We value your feedback',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1e3c72),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Your review helps us improve the service and assist the community better.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 50),

                  Center(
                    child: Column(
                      children: [
                        const Text(
                          'How was your experience?',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1e3c72),
                          ),
                        ),

                        const SizedBox(height: 20),

                        RatingBar.builder(
                          initialRating: 0,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 50,
                          itemPadding: const EdgeInsets.symmetric(horizontal: 8),
                          itemBuilder: (context, _) => const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                          ),
                          onRatingUpdate: (rating) {
                            setState(() => _rating = rating);
                          },
                        ),

                        const SizedBox(height: 12),

                        Text(
                          _rating == 0
                              ? 'Tap a star to rate'
                              : '${_rating.toStringAsFixed(1)} / 5.0',
                          style: TextStyle(
                            fontSize: 18,
                            color: _rating == 0
                                ? Colors.grey
                                : const Color(0xFF1e3c72),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 60),

                  TextFormField(
                    controller: _reviewController,
                    maxLines: 6,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter your review";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Write your review',
                      hintText:
                      'Share your thoughts, suggestions, or experience...',
                      labelStyle: const TextStyle(
                        color: Color(0xFF1e3c72),
                        fontWeight: FontWeight.w600,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                        const BorderSide(color: Colors.grey, width: 0.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(
                            color: Color(0xFF00b4db), width: 2),
                      ),
                      contentPadding: const EdgeInsets.all(24),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 60),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _sendData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00b4db),
                        foregroundColor: Colors.white,
                        elevation: 10,
                        shadowColor:
                        const Color(0xFF00b4db).withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                        height: 28,
                        width: 28,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                          : const Text(
                        'Submit Review',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}