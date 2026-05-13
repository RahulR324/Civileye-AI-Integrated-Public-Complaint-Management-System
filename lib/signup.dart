// // import 'dart:convert';
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:fluttertoast/fluttertoast.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:image_picker/image_picker.dart';
// //
// //
// //
// // void main() {
// //   runApp( MyAddUserPage(title: '',));
// // }
// //
// // class MyAddUserPage extends StatefulWidget {
// //   const MyAddUserPage({super.key, required this.title});
// //
// //   final String title;
// //   @override
// //   State<MyAddUserPage> createState() => _MyAddUserPageState();
// //
// // }
// // class _MyAddUserPageState extends State<MyAddUserPage> {
// //
// //   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
// //   final TextEditingController _nametextController = TextEditingController();
// //   final TextEditingController _emailtextController = TextEditingController();
// //   final TextEditingController _phonenotextController = TextEditingController();
// //   final TextEditingController _placetextController = TextEditingController();
// //   final TextEditingController _citytextController = TextEditingController();
// //   final TextEditingController _statetextController = TextEditingController();
// //   final TextEditingController _passwordtextController = TextEditingController();
// //   String gender='';
// //
// //   File? _selectedImage;
// //   Future<void> _chooseImage() async {
// //     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
// //     if (pickedFile != null) {
// //       setState(() {
// //         _selectedImage = File(pickedFile.path);
// //       });
// //     }
// //     else {
// //       Fluttertoast.showToast(msg: "No image selected");
// //     }
// //   }
// //
// //   Future<void> _sendData() async {
// //     String name = _nametextController.text;
// //     String email = _emailtextController.text;
// //     String phone = _phonenotextController.text;
// //     String place=_placetextController.text;
// //     String city=_citytextController.text;
// //     String state=_statetextController.text;
// //     String password=_passwordtextController.text;
// //
// //     SharedPreferences sh = await SharedPreferences.getInstance();
// //     String? url = sh.getString('url');
// //
// //     if (url == null) {
// //       Fluttertoast.showToast(msg: "Server URL not found.");
// //       return;
// //     }
// //
// //     final uri = Uri.parse('$url/user_registration/');
// //     var request = http.MultipartRequest('POST', uri);
// //     request.fields['name'] = name;
// //     request.fields['email'] = email;
// //     request.fields['phone'] = phone;
// //     request.fields['place'] = place;
// //     request.fields['city'] = city;
// //     request.fields['state'] = state;
// //     request.fields['password'] = password;
// //     request.fields['gender'] = gender;
// //
// //     if (_selectedImage != null) {
// //       request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
// //     }
// //
// //     try {
// //       var response = await request.send();
// //       var respStr = await response.stream.bytesToString();
// //       var data = jsonDecode(respStr);
// //
// //       if (response.statusCode == 200 && data['status'] == 'ok') {
// //         Fluttertoast.showToast(msg: "Submitted successfully.");
// //       } else {
// //         Fluttertoast.showToast(msg: "Submission failed.");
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
// //         // Navigator.pushReplacement(
// //         //   context,
// //         //   MaterialPageRoute(builder: (context) => const BankingDashboard()),
// //         // );
// //         return false;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: Text(widget.title),
// //           centerTitle: true,
// //           backgroundColor: Theme.of(context).colorScheme.primary,
// //           foregroundColor: Colors.white,
// //         ),
// //         body: SingleChildScrollView(
// //           padding: const EdgeInsets.all(16),
// //           child: Form(
// //             key: _formKey,
// //             child: Column(
// //               children: [
// //                 _selectedImage != null
// //                     ? Image.file(_selectedImage!, height: 150)
// //                     : const Text("No Image Selected"),
// //                 const SizedBox(height: 10),
// //                 ElevatedButton(
// //                   onPressed: _chooseImage,
// //                   child: const Text("Choose Image"),
// //                 ),
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _nametextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your Name',
// //                     border: OutlineInputBorder(),
// //                   ),
// //
// //                 ),
// //                 const SizedBox(height: 10),
// //                 TextFormField(
// //                   controller: _emailtextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your Email',
// //                     border: OutlineInputBorder(),
// //                   ),
// //                   keyboardType: TextInputType.emailAddress,
// //                   validator: (value) {
// //                     if (value == null || value.trim().isEmpty) {
// //                       return 'Email is required';
// //                     }
// //                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
// //                       return 'Enter a valid email';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //                 const SizedBox(height: 10),
// //                 TextFormField(
// //                   controller: _phonenotextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your Phone Number',
// //                     border: OutlineInputBorder(),
// //                   ),
// //                   keyboardType: TextInputType.phone,
// //                   validator: (value) {
// //                     if (value == null || value.trim().isEmpty) {
// //                       return 'Phone number is required';
// //                     }
// //                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
// //                       return 'Enter a valid 10-digit phone number';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //                 const SizedBox(height: 20),
// //                 Row(
// //                   children: [
// //                     Text('gender :'),
// //                     Text('male'),
// //                     Radio(value: 'male', groupValue: gender, onChanged: (value){
// //                       setState(() {
// //                         gender=value!;
// //                       });
// //                     }),
// //                     Text('Female'),
// //                     Radio(value: 'Female', groupValue: gender, onChanged: (value){
// //                       setState(() {
// //                         gender=value!;
// //                       });
// //                     }),
// //                     Text('Other'),
// //                     Radio(value: 'Other', groupValue: gender, onChanged: (value){
// //                       setState(() {
// //                         gender=value!;
// //                       });
// //                     }),
// //                   ],
// //                 ),
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _placetextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your Place',
// //                     border: OutlineInputBorder(),
// //                   ),
// //
// //                 ),
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _statetextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your State',
// //                     border: OutlineInputBorder(),
// //                   ),
// //
// //                 ),
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _citytextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your City',
// //                     border: OutlineInputBorder(),
// //                   ),
// //
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //                 TextFormField(
// //                   controller: _passwordtextController,
// //                   decoration: const InputDecoration(
// //                     labelText: 'Enter Your Password',
// //                     border: OutlineInputBorder(),
// //                   ),
// //
// //                 ),
// //                 ElevatedButton(
// //                   onPressed: () {
// //                     if (_formKey.currentState!.validate()) {
// //                       _sendData();
// //                     } else {
// //                       Fluttertoast.showToast(msg: "Please fix errors in the form");
// //                     }
// //                   },
// //                   child: const Text("Submit"),
// //                   style: ElevatedButton.styleFrom(
// //                     minimumSize: const Size.fromHeight(50),
// //                   ),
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
// import 'dart:io';
// import 'package:civileye/login.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
//
// void main() {
//   runApp(const MyAddUserPage(title: 'Add User'));
// }
//
// class MyAddUserPage extends StatefulWidget {
//   const MyAddUserPage({super.key, required this.title});
//
//   final String title;
//   @override
//   State<MyAddUserPage> createState() => _MyAddUserPageState();
// }
//
// class _MyAddUserPageState extends State<MyAddUserPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _nametextController = TextEditingController();
//   final TextEditingController _emailtextController = TextEditingController();
//   final TextEditingController _phonenotextController = TextEditingController();
//   final TextEditingController _placetextController = TextEditingController();
//   final TextEditingController _citytextController = TextEditingController();
//   final TextEditingController _passwordtextController = TextEditingController();
//
//   String gender = '';
//   File? _selectedImage;
//
//   // South Indian States
//   final List<String> _states = [
//     'Tamil Nadu',
//     'Kerala',
//     'Karnataka',
//     'Andhra Pradesh',
//     'Telangana',
//   ];
//
//   String? _selectedState;
//   String? _selectedDistrict;
//
//   // Districts mapping based on state
//   final Map<String, List<String>> _districts = {
//     'Tamil Nadu': [
//       'Chennai', 'Coimbatore', 'Madurai', 'Tiruchirappalli', 'Salem',
//       'Erode', 'Vellore', 'Thoothukudi', 'Tirunelveli', 'Kanyakumari'
//     ],
//     'Kerala': [
//       'Thiruvananthapuram', 'Kochi', 'Kozhikode', 'Thrissur', 'Kannur',
//       'Kollam', 'Palakkad', 'Alappuzha', 'Kottayam', 'Malappuram'
//     ],
//     'Karnataka': [
//       'Bengaluru', 'Mysuru', 'Mangaluru', 'Hubli', 'Belagavi',
//       'Kalaburagi', 'Davangere', 'Shivamogga', 'Ballari', 'Tumakuru'
//     ],
//     'Andhra Pradesh': [
//       'Visakhapatnam', 'Vijayawada', 'Guntur', 'Nellore', 'Kurnool',
//       'Rajahmundry', 'Tirupati', 'Kakinada', 'Kadapa', 'Anantapur'
//     ],
//     'Telangana': [
//       'Hyderabad', 'Warangal', 'Nizamabad', 'Karimnagar', 'Khammam',
//       'Mahbubnagar', 'Nalgonda', 'Adilabad', 'Suryapet', 'Medak'
//     ],
//   };
//
//   List<String> _currentDistricts = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _selectedState = null;
//     _selectedDistrict = null;
//     _currentDistricts = [];
//   }
//
//   void _updateDistricts() {
//     setState(() {
//       _currentDistricts = _selectedState != null
//           ? _districts[_selectedState!] ?? []
//           : [];
//       _selectedDistrict = _currentDistricts.isNotEmpty ? _currentDistricts[0] : null;
//     });
//   }
//
//   Future<void> _chooseImage() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//       });
//     } else {
//       Fluttertoast.showToast(msg: "No image selected");
//     }
//   }
//
//   Future<void> _sendData() async {
//     if (_selectedState == null || _selectedDistrict == null) {
//       Fluttertoast.showToast(msg: "Please select State and District");
//       return;
//     }
//
//     String name = _nametextController.text;
//     String email = _emailtextController.text;
//     String phone = _phonenotextController.text;
//     String place = _placetextController.text;
//     String city = _citytextController.text;
//     String password = _passwordtextController.text;
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/user_registration/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['name'] = name;
//     request.fields['email'] = email;
//     request.fields['phone'] = phone;
//     request.fields['place'] = place;
//     request.fields['city'] = city;
//     request.fields['state'] = _selectedState!;
//     request.fields['district'] = _selectedDistrict!;
//     request.fields['password'] = password;
//     request.fields['gender'] = gender;
//
//     if (_selectedImage != null) {
//       request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
//     }
//
//     try {
//       var response = await request.send();
//       var respStr = await response.stream.bytesToString();
//       var data = jsonDecode(respStr);
//
//       if (response.statusCode == 200 && data['status'] == 'ok') {
//         Fluttertoast.showToast(msg: "Submitted successfully.");
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//
//
//       } else {
//         Fluttertoast.showToast(msg: "Submission failed.");
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: "Error: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 _selectedImage != null
//                     ? Image.file(_selectedImage!, height: 150, fit: BoxFit.cover)
//                     : const Text("No Image Selected"),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: _chooseImage,
//                   child: const Text("Choose Image"),
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _nametextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Name',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Name is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _emailtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Email',
//                     border: OutlineInputBorder(),
//                   ),
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Email is required';
//                     }
//                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                       return 'Enter a valid email';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _phonenotextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Phone Number',
//                     border: OutlineInputBorder(),
//                   ),
//                   keyboardType: TextInputType.phone,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Phone number is required';
//                     }
//                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                       return 'Enter a valid 10-digit phone number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   children: [
//                     const Text('Gender: '),
//                     _buildRadio('Male', 'male'),
//                     _buildRadio('Female', 'Female'),
//                     _buildRadio('Other', 'Other'),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _placetextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Place',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Place is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 // State Dropdown
//                 DropdownButtonFormField<String>(
//                   value: _selectedState,
//                   decoration: const InputDecoration(
//                     labelText: 'Select State',
//                     border: OutlineInputBorder(),
//                   ),
//                   items: _states.map((state) {
//                     return DropdownMenuItem(value: state, child: Text(state));
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       _selectedState = value;
//                       _updateDistricts();
//                     });
//                   },
//                   validator: (value) {
//                     if (value == null) return 'Please select a state';
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 // District Dropdown
//                 DropdownButtonFormField<String>(
//                   value: _selectedDistrict,
//                   decoration: const InputDecoration(
//                     labelText: 'Select District',
//                     border: OutlineInputBorder(),
//                   ),
//                   items: _currentDistricts.map((district) {
//                     return DropdownMenuItem(value: district, child: Text(district));
//                   }).toList(),
//                   onChanged: _selectedState == null
//                       ? null
//                       : (value) {
//                     setState(() {
//                       _selectedDistrict = value;
//                     });
//                   },
//                   validator: (value) {
//                     if (value == null) return 'Please select a district';
//                     return null;
//                   },
//                   disabledHint: const Text("Select State First"),
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _citytextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your City',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'City is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _passwordtextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Password',
//                     border: OutlineInputBorder(),
//                   ),
//                   obscureText: true,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Password is required';
//                     }
//                     if (value.length < 6) {
//                       return 'Password must be at least 6 characters';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 30),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       _sendData();
//                     } else {
//                       Fluttertoast.showToast(msg: "Please fix errors in the form");
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                   child: const Text("Submit"),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildRadio(String label, String value) {
//     return Row(
//       children: [
//         Radio<String>(
//           value: value,
//           groupValue: gender,
//           onChanged: (val) {
//             setState(() {
//               gender = val!;
//             });
//           },
//         ),
//         Text(label),
//       ],
//     );
//   }
// }


import 'dart:convert';
import 'dart:io';
import 'package:civileye/login.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyAddUserPage(title: 'Register'));
}

class MyAddUserPage extends StatefulWidget {
  const MyAddUserPage({super.key, required this.title});

  final String title;
  @override
  State<MyAddUserPage> createState() => _MyAddUserPageState();
}

class _MyAddUserPageState extends State<MyAddUserPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nametextController = TextEditingController();
  final TextEditingController _emailtextController = TextEditingController();
  final TextEditingController _phonenotextController = TextEditingController();
  final TextEditingController _placetextController = TextEditingController();
  final TextEditingController _citytextController = TextEditingController();
  final TextEditingController _passwordtextController = TextEditingController();

  String gender = '';
  File? _selectedImage;

  // South Indian States
  final List<String> _states = [
    'Tamil Nadu',
    'Kerala',
    'Karnataka',
    'Andhra Pradesh',
    'Telangana',
  ];

  String? _selectedState;
  String? _selectedDistrict;

  final Map<String, List<String>> _districts = {
    'Tamil Nadu': [
      'Chennai', 'Coimbatore', 'Madurai', 'Tiruchirappalli', 'Salem',
      'Erode', 'Vellore', 'Thoothukudi', 'Tirunelveli', 'Kanyakumari'
    ],
    'Kerala': [
      'Thiruvananthapuram', 'Kochi', 'Kozhikode', 'Thrissur', 'Kannur',
      'Kollam', 'Palakkad', 'Alappuzha', 'Kottayam', 'Malappuram'
    ],
    'Karnataka': [
      'Bengaluru', 'Mysuru', 'Mangaluru', 'Hubli', 'Belagavi',
      'Kalaburagi', 'Davangere', 'Shivamogga', 'Ballari', 'Tumakuru'
    ],
    'Andhra Pradesh': [
      'Visakhapatnam', 'Vijayawada', 'Guntur', 'Nellore', 'Kurnool',
      'Rajahmundry', 'Tirupati', 'Kakinada', 'Kadapa', 'Anantapur'
    ],
    'Telangana': [
      'Hyderabad', 'Warangal', 'Nizamabad', 'Karimnagar', 'Khammam',
      'Mahbubnagar', 'Nalgonda', 'Adilabad', 'Suryapet', 'Medak'
    ],
  };

  List<String> _currentDistricts = [];

  @override
  void initState() {
    super.initState();
    _selectedState = null;
    _selectedDistrict = null;
    _currentDistricts = [];
  }

  void _updateDistricts() {
    setState(() {
      _currentDistricts = _selectedState != null
          ? _districts[_selectedState!] ?? []
          : [];
      _selectedDistrict = _currentDistricts.isNotEmpty ? _currentDistricts[0] : null;
    });
  }

  Future<void> _chooseImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    } else {
      Fluttertoast.showToast(msg: "No image selected");
    }
  }

  Future<void> _sendData() async {
    if (_selectedState == null || _selectedDistrict == null) {
      Fluttertoast.showToast(msg: "Please select State and District");
      return;
    }
    if (gender.isEmpty) {
      Fluttertoast.showToast(msg: "Please select Gender");
      return;
    }

    String name = _nametextController.text.trim();
    String email = _emailtextController.text.trim();
    String phone = _phonenotextController.text.trim();
    String place = _placetextController.text.trim();
    String city = _citytextController.text.trim();
    String password = _passwordtextController.text;

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');

    if (url == null) {
      Fluttertoast.showToast(msg: "Server URL not found.");
      return;
    }

    final uri = Uri.parse('$url/user_registration/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['name'] = name;
    request.fields['email'] = email;
    request.fields['phone'] = phone;
    request.fields['place'] = place;
    request.fields['city'] = city;
    request.fields['state'] = _selectedState!;
    request.fields['district'] = _selectedDistrict!;
    request.fields['password'] = password;
    request.fields['gender'] = gender;

    if (_selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
    }

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        Fluttertoast.showToast(msg: "Registration successful!");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const login()),
        );
      } else {
        Fluttertoast.showToast(msg: "Registration failed. Try again.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Network error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // --light-bg
      appBar: AppBar(
        title: const Text('Register Account'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1e3c72), // --primary-blue
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // App Title / Icon
                // const Icon(
                //   Icons.gavel_rounded,
                //   size: 80,
                //   color: Color(0xFF1e3c72),
                // ),
                const SizedBox(height: 16),
                const Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1e3c72),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Join the Public Complaint Portal',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
                const SizedBox(height: 32),

                // Profile Image Picker
                GestureDetector(
                  onTap: _chooseImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: _selectedImage != null ? FileImage(_selectedImage!) : null,
                    child: _selectedImage == null
                        ? const Icon(Icons.add_a_photo, size: 40, color: Colors.grey)
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tap to add profile photo',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 32),

                // Form Fields
                _buildTextField(_nametextController, 'Full Name', Icons.person_outline),
                const SizedBox(height: 16),
                _buildTextField(_emailtextController, 'Email Address', Icons.email,
                    keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 16),
                _buildTextField(_phonenotextController, 'Phone Number', Icons.phone_outlined,
                    keyboardType: TextInputType.phone),
                const SizedBox(height: 24),

                // Gender Selection
                const Align(alignment: Alignment.centerLeft, child: Text('Gender', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildGenderOption('Male', 'male'),
                    _buildGenderOption('Female', 'Female'),
                    _buildGenderOption('Other', 'Other'),
                  ],
                ),
                const SizedBox(height: 24),

                _buildTextField(_placetextController, 'Place / Locality', Icons.location_on_outlined),
                const SizedBox(height: 16),

                // State Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedState,
                  decoration: _dropdownDecoration('Select State'),
                  items: _states.map((state) => DropdownMenuItem(value: state, child: Text(state))).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedState = value;
                      _updateDistricts();
                    });
                  },
                  validator: (value) => value == null ? 'Please select a state' : null,
                ),
                const SizedBox(height: 16),

                // District Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedDistrict,
                  decoration: _dropdownDecoration('Select District'),
                  items: _currentDistricts
                      .map((district) => DropdownMenuItem(value: district, child: Text(district)))
                      .toList(),
                  onChanged: _selectedState == null ? null : (value) => setState(() => _selectedDistrict = value),
                  validator: (value) => value == null ? 'Please select a district' : null,
                  disabledHint: const Text("Select State First"),
                ),
                const SizedBox(height: 16),

                _buildTextField(_citytextController, 'City', Icons.location_city_outlined),
                const SizedBox(height: 16),

                // Password Field
                TextFormField(
                  controller: _passwordtextController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF2a5298), width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }

                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }

                    if (!RegExp(r'[A-Z]').hasMatch(value)) {
                      return 'Must include at least one uppercase letter';
                    }

                    if (!RegExp(r'[a-z]').hasMatch(value)) {
                      return 'Must include at least one lowercase letter';
                    }

                    if (!RegExp(r'[0-9]').hasMatch(value)) {
                      return 'Must include at least one number';
                    }

                    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                      return 'Must include at least one special character';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 36),

                // Register Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _sendData();
                      } else {
                        Fluttertoast.showToast(msg: "Please fill all required fields correctly");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1e3c72),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 3,
                    ),
                    child: const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    TextButton(
                      onPressed: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const login()),
                      ),
                      child: const Text(
                        'Login Here',
                        style: TextStyle(color: Color(0xFF00b4db), fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2a5298), width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }
        if (label == 'Full Name') {
          String trimmed = value.trim();
          if (RegExp(r'[0-9]').hasMatch(trimmed)) {
            return 'Numbers are not allowed in name';
          }
          if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(trimmed)) {
            return 'Only letters, space, hyphen and apostrophe allowed';
          }
          if (trimmed.length < 2) {
            return 'Name is too short';
          }
        }
        if (label.contains('Email') && !RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
          return 'Enter a valid email';
        }
        if (label.contains('Phone') && !RegExp(r'^[0-9]{10}$').hasMatch(value)) {
          return 'Enter a valid 10-digit phone number';
        }
        return null;
      },
    );
  }

  InputDecoration _dropdownDecoration(String label) {
    return InputDecoration(
      labelText: label,
      prefixIcon: const Icon(Icons.map_outlined),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2a5298), width: 2),
      ),
    );
  }

  Widget _buildGenderOption(String label, String value) {
    return Expanded(
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Radio<String>(
          value: value,
          groupValue: gender,
          activeColor: const Color(0xFF00b4db),
          onChanged: (val) => setState(() => gender = val!),
        ),
        title: Text(label),
      ),
    );
  }

  @override
  void dispose() {
    _nametextController.dispose();
    _emailtextController.dispose();
    _phonenotextController.dispose();
    _placetextController.dispose();
    _citytextController.dispose();
    _passwordtextController.dispose();
    super.dispose();
  }
}