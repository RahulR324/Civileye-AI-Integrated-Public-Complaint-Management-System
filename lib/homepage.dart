// import 'dart:convert';
//
// import 'package:civileye/Review.dart';
// import 'package:civileye/changepassword.dart';
// import 'package:civileye/viewcomplaint.dart';
// import 'package:civileye/viewprofile.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// import 'complaint.dart';
//
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: homepage(),
//   ));
// }
//
// class homepage extends StatefulWidget {
//   const homepage({super.key});
//
//   @override
//   State<homepage> createState() => _homepageState();
// }
//
// class _homepageState extends State<homepage> {
//
//
//   _homepageState(){
//     _send_data();
//   }
//
//
//
//   String name_ = "";
//   String gender_ = "";
//   String email_ = "";
//   String phone_ = "";
//   String place_ = "";
//   String district_ = "";
//   String state_ = "";
//   String city_ = "";
//   String photo_ = "";
//   bool isLoading = true;
//
//   void _send_data() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String img_url = sh.getString('img_url').toString();
//
//       final urls = Uri.parse('$url/user_viewProfile/');
//       final response = await http.post(urls, body: {
//         'lid': lid,
//       });
//
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String name = jsonDecode(response.body)['name'];
//           String gender = jsonDecode(response.body)['gender'];
//           String email = jsonDecode(response.body)['email'];
//           String phone = jsonDecode(response.body)['phone'];
//           String place = jsonDecode(response.body)['place'];
//           String district = jsonDecode(response.body)['district'];
//           String state = jsonDecode(response.body)['state'];
//           String city = jsonDecode(response.body)['city'];
//           String photo = img_url + jsonDecode(response.body)['photo'];
//
//           setState(() {
//             name_ = name;
//             gender_ = gender;
//             email_ = email;
//             phone_ = phone;
//             place_ = place;
//             district_ = district;
//             state_ = state;
//             city_ = city;
//             photo_ = photo;
//             isLoading = false;
//           });
//         } else {
//           setState(() {
//             isLoading = false;
//           });
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         setState(() {
//           isLoading = false;
//         });
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: ()async {
//         return false;
//       },
//       child: Scaffold(
//         // drawer: const Drawer(
//         //   child: DrawerContent(),
//         // ),
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           iconTheme: const IconThemeData(color: Colors.black87),
//           // actions: const [
//           //   Icon(Icons.notifications_none),
//           //   SizedBox(width: 16),
//           // ],
//         ),
//         backgroundColor: const Color(0xFFF5F6FA),
//         body: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//                Row(
//                 children: [
//                   CircleAvatar(
//                     backgroundImage: NetworkImage(photo_),
//                     // backgroundImage: AssetImage('assets/user.jpg'),
//                     radius: 25,
//                   ),
//                   SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Hi ${name_},',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                       Text(
//                         'What do you want to do today?',
//                         style: TextStyle(color: Colors.black54),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 30),
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(''),
//                         SizedBox(height: 6),
//                         Text(
//                           '',
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(''),
//                         SizedBox(height: 6),
//                         Text(
//                           '',
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 25),
//               const Text(
//                 'Quick Actions',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 15),
//               Expanded(
//                 child: GridView.count(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 15,
//                   mainAxisSpacing: 15,
//                   children: [
//                     ActionCard(
//                       title: 'View Profile',
//                       color: Colors.pinkAccent,
//                       icon: Icons.person,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => ViewProfile()),
//                         );
//                       },
//                     ),
//                     ActionCard(
//                       title: 'change password',
//                       color: Colors.deepPurple,
//                       icon: Icons.lock,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => changepassword()),
//                         );
//                       },
//                     ),
//                     ActionCard(
//                       title: 'Register Complaint',
//                       color: Colors.deepPurple,
//                       icon: Icons.feedback,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => ComplaintPage(title: '',)),
//                         );
//                       },
//                     ),
//                     ActionCard(
//                       title: 'View Status',
//                       color: Colors.deepPurple,
//                       icon: Icons.preview,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => view_complaint()),
//                         );
//                       },
//                     ),
//                     ActionCard(
//                       title: 'Review',
//                       color: Colors.deepPurple,
//                       icon: Icons.rate_review,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => ReviewPage(title: '')),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class ActionCard extends StatelessWidget {
//   final String title;
//   final Color color;
//   final IconData icon;
//   final VoidCallback? onTap; // ADD this
//
//   const ActionCard({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.icon,
//     this.onTap, // ADD this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap, // USE this
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               backgroundColor: color,
//               child: Icon(icon, color: Colors.white),
//             ),
//             const SizedBox(height: 10),
//             Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// // class DrawerContent extends StatefulWidget {
// //   const DrawerContent({super.key});
// //
// //   @override
// //   State<DrawerContent> createState() => _DrawerContentState();
// // }
//
// // class _DrawerContentState extends State<DrawerContent> {
// //   void showDrawerMessage(String message) {
// //     Navigator.pop(context); // Close drawer
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text(message)),
// //     );
// //   }
// //
// //   // @override
// //   // Widget build(BuildContext context) {
// //   //   return ListView(
// //   //     padding: EdgeInsets.zero,
// //   //     children: [
// //   //       const DrawerHeader(
// //   //         decoration: BoxDecoration(color: Colors.blue),
// //   //         child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.dashboard),
// //   //         title: const Text('Dashboard'),
// //   //         onTap: () => showDrawerMessage('Dashboard selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.receipt),
// //   //         title: const Text('Add User'),
// //   //         onTap: () => showDrawerMessage('Bills selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.send),
// //   //         title: const Text('Transfers'),
// //   //         onTap: () => showDrawerMessage('Transfers selected'),
// //   //       ),
// //   //       ListTile(
// //   //         leading: const Icon(Icons.settings),
// //   //         title: const Text('Settings'),
// //   //         onTap: () => showDrawerMessage('Settings selected'),
// //   //       ),
// //   //     ],
// //   //   );
// //   // }
// // }



import 'dart:convert';

import 'package:civileye/Review.dart';
import 'package:civileye/changepassword.dart';
import 'package:civileye/viewcomplaint.dart';
import 'package:civileye/viewprofile.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'chatbot.dart';
import 'complaint.dart';
import 'login.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: homepage(),
  ));
}

class homepage extends StatefulWidget {
  const homepage({super.key});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> with SingleTickerProviderStateMixin {
  _homepageState() {
    _send_data();
    loadComplaintCount();
  }

  String name_ = "";
  String gender_ = "";
  String email_ = "";
  String phone_ = "";
  String place_ = "";
  String district_ = "";
  String state_ = "";
  String city_ = "";
  String photo_ = "";
  bool isLoading = true;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.forward();
  }

  int noComplaint = 0;
  int resolvedComplaint = 0; // optional for future

  Future<void> loadComplaintCount() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      noComplaint = int.parse(sh.getString('no_complaint').toString());
      resolvedComplaint = int.parse(sh.getString('resolvedComplaint').toString());
    });
  }



  @override
  void dispose() {
    _animationController.dispose();

    loadComplaintCount();

    super.dispose();
  }

  void _send_data() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String img_url = sh.getString('img_url').toString();

      final urls = Uri.parse('$url/user_viewProfile/');
      final response = await http.post(urls, body: {
        'lid': lid,
      });

      if (response.statusCode == 200) {
        String status = jsonDecode(response.body)['status'];
        if (status == 'ok') {
          String name = jsonDecode(response.body)['name'];
          String gender = jsonDecode(response.body)['gender'];
          String email = jsonDecode(response.body)['email'];
          String phone = jsonDecode(response.body)['phone'];
          String place = jsonDecode(response.body)['place'];
          String district = jsonDecode(response.body)['district'];
          String state = jsonDecode(response.body)['state'];
          String city = jsonDecode(response.body)['city'];
          String photo = img_url + jsonDecode(response.body)['photo'];

          setState(() {
            name_ = name;
            gender_ = gender;
            email_ = email;
            phone_ = phone;
            place_ = place;
            district_ = district;
            state_ = state;
            city_ = city;
            photo_ = photo;
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(msg: 'Not Found');
        }
      } else {
        setState(() {
          isLoading = false;
        });
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF1e3c72),
          foregroundColor: Colors.white, // Ensures icons and text are visible on dark background
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          // centerTitle: true,
          title: const Text(
            'CivilEye', // Or your app name / page title
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Sign Out',
              onPressed: () {
                // Show confirmation dialog
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: const Text(
                        'Sign Out',
                        style: TextStyle(
                          color: Color(0xFF1e3c72),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: const Text('Are you sure you want to sign out?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            // Clear shared preferences (logout)
                            // SharedPreferences prefs = await SharedPreferences.getInstance();
                            // await prefs.clear(); // Or remove specific keys like 'lid', 'url', etc.

                            // Navigate to login and remove all previous routes
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => login()), // Replace with your Login page
                                  (route) => false,
                            );

                            Fluttertoast.showToast(msg: "Signed out successfully");
                          },
                          child: const Text(
                            'Sign Out',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            const SizedBox(width: 8), // Small padding at the end
          ],
        ),
        backgroundColor: const Color(0xFFF5F6FA),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting Section
                Row(
                  children: [
                    Hero(
                      tag: 'user_avatar',
                      child: CircleAvatar(
                        radius: 32,
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage: NetworkImage(photo_),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back,',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                            ),
                          ),
                          Text(
                            name_,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1e3c72),
                            ),
                          ),
                          Text(
                            'What would you like to do today?',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Stats Card (optional placeholder - kept empty as original)
                // ScaleTransition(
                //   scale: _scaleAnimation,
                //   child: Container(
                //     width: double.infinity,
                //     padding: const EdgeInsets.all(24),
                //     decoration: BoxDecoration(
                //       gradient: const LinearGradient(
                //         colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
                //         begin: Alignment.topLeft,
                //         end: Alignment.bottomRight,
                //       ),
                //       borderRadius: BorderRadius.circular(24),
                //       boxShadow: [
                //         BoxShadow(
                //           color: Colors.black.withOpacity(0.1),
                //           blurRadius: 15,
                //           offset: const Offset(0, 8),
                //         ),
                //       ],
                //     ),
                //     child: const Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceAround,
                //       children: [
                //         // You can add real stats here later
                //         Column(
                //           children: [
                //             Text(
                //               'Complaints',
                //               style: TextStyle(color: Colors.white70, fontSize: 14),
                //             ),
                //             SizedBox(height: 8),
                //             Text(
                //               '0',
                //               style: TextStyle(
                //                 color: Colors.white,
                //                 fontSize: 28,
                //                 fontWeight: FontWeight.bold,
                //               ),
                //             ),
                //           ],
                //         ),
                //         Column(
                //           children: [
                //             Text(
                //               'Resolved',
                //               style: TextStyle(color: Colors.white70, fontSize: 14),
                //             ),
                //             SizedBox(height: 8),
                //             Text(
                //               '0',
                //               style: TextStyle(
                //                 color: Colors.white,
                //                 fontSize: 28,
                //                 fontWeight: FontWeight.bold,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row( // ❌ const removed
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Complaints',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              noComplaint.toString(), // ✅ dynamic value
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Text(
                              'Resolved',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              resolvedComplaint.toString(), // future use
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),


                const SizedBox(height: 40),

                const Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1e3c72),
                  ),
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                    children: [
                      ActionCard(
                        title: 'View Profile',
                        color: const Color(0xFF00b4db),
                        icon: Icons.person_outline,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ViewProfile()),
                          );
                        },
                      ),
                      ActionCard(
                        title: 'Change Password',
                        color: const Color(0xFF2a5298),
                        icon: Icons.lock_outline,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => changepassword()),
                          );
                        },
                      ),
                      ActionCard(
                        title: 'Register Complaint',
                        color: const Color(0xFF1e3c72),
                        icon: Icons.feedback_outlined,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ComplaintPage(title: '')),
                          );
                        },
                      ),
                      ActionCard(
                        title: 'View Status',
                        color: const Color(0xFF00b4db),
                        icon: Icons.remove_red_eye_outlined,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => view_complaint()),
                          );
                        },
                      ),
                      ActionCard(
                        title: 'Review',
                        color: const Color(0xFF2a5298),
                        icon: Icons.rate_review_outlined,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ReviewPage(title: '')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ChatScreen()),
          );
        },child: Icon(Icons.smart_toy_outlined),),
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  const ActionCard({
    super.key,
    required this.title,
    required this.color,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        transform: Matrix4.identity()..scale(onTap != null ? 1.0 : 1.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 40,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Color(0xFF1e3c72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
