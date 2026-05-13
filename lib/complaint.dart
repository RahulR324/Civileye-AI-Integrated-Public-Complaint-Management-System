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
// import 'package:civileye/Review.dart';
// import 'package:civileye/login.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:location/location.dart' as loc;
// import 'package:geocoding/geocoding.dart';
// import 'package:location/location.dart';
//
// import 'homepage.dart';
//
// void main() {
//   runApp(const ComplaintPage(title: 'Register Complaint'));
// }
//
// class ComplaintPage extends StatefulWidget {
//   const ComplaintPage({super.key, required this.title});
//
//   final String title;
//   @override
//   State<ComplaintPage> createState() => _ComplaintPageState();
// }
//
// class _ComplaintPageState extends State<ComplaintPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final TextEditingController _complainttextController = TextEditingController();
//   final loc.Location location = loc.Location();
//   String? _place;
//   double? _latitude;
//   double? _longitude;
//
//
//
//   String gender = '';
//   File? _selectedImage;
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     _getLocation();
//   }
//
//   Future<void> _getLocation() async {
//     bool _serviceEnabled;
//     PermissionStatus _permissionGranted;
//     LocationData _locationData;
//
//     // Check service
//     _serviceEnabled = await location.serviceEnabled();
//     if (!_serviceEnabled) {
//       _serviceEnabled = await location.requestService();
//       if (!_serviceEnabled) return;
//     }
//
//     // Check permission
//     _permissionGranted = await location.hasPermission();
//     if (_permissionGranted == PermissionStatus.denied) {
//       _permissionGranted = await location.requestPermission();
//       if (_permissionGranted != PermissionStatus.granted) return;
//     }
//
//     // Get location
//     _locationData = await location.getLocation();
//     setState(() {
//       _latitude = _locationData.latitude;
//       _longitude = _locationData.longitude;
//     });
//
//     // Convert to address
//     List<Placemark> placemarks = await placemarkFromCoordinates(
//       _latitude!,
//       _longitude!,
//     );
//
//     Placemark place = placemarks[0];
//     setState(() {
//       _place =place.locality;
//     });
//   }
//
//
//
//
//   Future<void> _chooseImage() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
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
//
//
//     String Complaint = _complainttextController.text;
//     String lat = _latitude.toString();
//     String long = _longitude.toString();
//
//
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String? url = sh.getString('url');
//     String? lid = sh.getString('lid');
//
//     if (url == null) {
//       Fluttertoast.showToast(msg: "Server URL not found.");
//       return;
//     }
//
//     final uri = Uri.parse('$url/registercomplaint/');
//     var request = http.MultipartRequest('POST', uri);
//     request.fields['lid'] = lid!;
//     request.fields['Complaint'] = Complaint;
//     request.fields['lat'] = lat;
//     request.fields['long'] = long;
//     request.fields['place'] = _place!;
//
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
//         // Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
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
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Register Complaint'),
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
//                   child: const Text("capture Image"),
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _complainttextController,
//                   decoration: const InputDecoration(
//                     labelText: 'Enter Your Complaint',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Complaint is required';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 30),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       _sendData();
//                       // Fluttertoast.showToast(msg: "msg");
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
// }




import 'dart:convert';
import 'dart:io';
import 'package:civileye/homepage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart';

void main() {
  runApp(const ComplaintPage(title: 'Register Complaint'));
}

class ComplaintPage extends StatefulWidget {
  const ComplaintPage({super.key, required this.title});

  final String title;
  @override
  State<ComplaintPage> createState() => _ComplaintPageState();
}

class _ComplaintPageState extends State<ComplaintPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _complainttextController = TextEditingController();

  final loc.Location location = loc.Location();
  String? _place;
  double? _latitude;
  double? _longitude;

  File? _selectedImage;
  bool _isLoadingLocation = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    bool _serviceEnabled;
    loc.PermissionStatus _permissionGranted;
    loc.LocationData _locationData;

    setState(() => _isLoadingLocation = true);

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        setState(() => _isLoadingLocation = false);
        return;
      }
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == loc.PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != loc.PermissionStatus.granted) {
        setState(() => _isLoadingLocation = false);
        return;
      }
    }

    _locationData = await location.getLocation();
    setState(() {
      _latitude = _locationData.latitude;
      _longitude = _locationData.longitude;
    });

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        _latitude!,
        _longitude!,
      );
      Placemark place = placemarks[0];
      setState(() {
        _place = place.locality ?? 'Unknown Location';
        _isLoadingLocation = false;
      });
    } catch (e) {
      setState(() {
        _place = 'Location Detected';
        _isLoadingLocation = false;
      });
    }
  }

  Future<void> _chooseImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    } else {
      Fluttertoast.showToast(msg: "No image captured");
    }
  }

  Future<void> _sendData() async {
    if (!_formKey.currentState!.validate()) {
      Fluttertoast.showToast(msg: "Please describe your complaint");
      return;
    }

    if (_isLoadingLocation) {
      Fluttertoast.showToast(msg: "Please wait for location to load");
      return;
    }

    setState(() => _isSubmitting = true);

    String complaint = _complainttextController.text.trim();
    String lat = _latitude.toString();
    String long = _longitude.toString();

    SharedPreferences sh = await SharedPreferences.getInstance();
    String? url = sh.getString('url');
    String? lid = sh.getString('lid');

    if (url == null || lid == null) {
      Fluttertoast.showToast(msg: "Session error. Please login again.");
      setState(() => _isSubmitting = false);
      return;
    }

    final uri = Uri.parse('$url/registercomplaint/');
    var request = http.MultipartRequest('POST', uri);
    request.fields['lid'] = lid;
    request.fields['complaint'] = complaint;
    request.fields['lat'] = lat;
    request.fields['long'] = long;
    request.fields['place'] = _place ?? 'Unknown';

    if (_selectedImage != null) {
      request.files.add(await http.MultipartFile.fromPath('photo', _selectedImage!.path));
    }

    try {
      var response = await request.send();
      var respStr = await response.stream.bytesToString();
      var data = jsonDecode(respStr);

      // if (response.statusCode == 200 && data['status'] == 'ok') {
      //   Fluttertoast.showToast(
      //     msg: "Complaint registered successfully!",
      //     backgroundColor: Colors.green,
      //     textColor: Colors.white,
      //   );
      //   Navigator.pushAndRemoveUntil(
      //     context,
      //     MaterialPageRoute(builder: (context) => const homepage()),
      //         (route) => false,
      //   );
      // }
      if (response.statusCode == 200 && data['status'] == 'ok') {

        if (data['message'] != null &&
            data['message'].toString().toLowerCase().contains("fake")) {

          _showFakeImageAlert(data['message']);
          return;
        }

        Fluttertoast.showToast(
          msg: "Complaint registered successfully!",
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const homepage()),
              (route) => false,
        );
      }

      else {
        Fluttertoast.showToast(msg: "Failed to submit complaint. Try again.");
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Network error: $e");
    } finally {
      setState(() => _isSubmitting = false);
    }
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
          title: const Text('Register Complaint'),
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
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Text
                const Text(
                  'Report an Issue',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1e3c72),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Help us improve your community by reporting civil issues.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 40),

                // Image Capture Section
                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade300, width: 2, style: BorderStyle.solid),
                        ),
                        child: _selectedImage != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.file(
                            _selectedImage!,
                            fit: BoxFit.cover,
                          ),
                        )
                            : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.camera_alt, size: 50, color: Color(0xFF2a5298)),
                            SizedBox(height: 12),
                            Text(
                              'No image captured yet',
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: _chooseImage,
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Capture Evidence Photo', style: TextStyle(fontSize: 16)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2a5298),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Complaint Description
                TextFormField(
                  controller: _complainttextController,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: 'Describe the Complaint',
                    hintText: 'Provide details about the issue...',
                    labelStyle: const TextStyle(color: Color(0xFF1e3c72), fontWeight: FontWeight.w600),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(color: Color(0xFF00b4db), width: 2),
                    ),
                    contentPadding: const EdgeInsets.all(20),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please describe the complaint';
                    }
                    if (value.trim().length < 10) {
                      return 'Description should be at least 10 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                // Location Info Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.15),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00b4db).withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.location_on, color: Color(0xFF00b4db), size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Detected Location',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isLoadingLocation
                                  ? 'Fetching location...'
                                  : (_place ?? 'Unknown'),
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1e3c72),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_isLoadingLocation)
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF00b4db)),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 50),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _sendData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00b4db),
                      foregroundColor: Colors.white,
                      elevation: 10,
                      shadowColor: const Color(0xFF00b4db).withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                      height: 28,
                      width: 28,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                    )
                        : const Text(
                      'Submit Complaint',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  void _showFakeImageAlert(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text(
          "Fake Image Detected",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _selectedImage = null; // remove image
              });
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

}