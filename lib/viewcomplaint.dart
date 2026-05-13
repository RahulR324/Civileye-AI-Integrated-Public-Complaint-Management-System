// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// import 'homepage.dart';
//
// void main(){
//   runApp(myapp());
// }
//
// class myapp extends StatelessWidget {
//   const myapp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: view_complaint(),);
//   }
// }
//
//
//
// class view_complaint extends StatefulWidget {
//   const view_complaint({super.key});
//
//   @override
//   State<view_complaint> createState() => _view_complaintState();
// }
//
// class _view_complaintState extends State<view_complaint> {
//   List<Map<String, dynamic>> users = [];
//
//
//   @override
//   void initState() {
//     super.initState();
//     viewUsers("");
//   }
//
//   Future<void> viewUsers(String searchValue) async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url') ?? '';
//       String img = sh.getString('img_url') ?? '';
//       String lid = sh.getString('lid') ?? '';
//       String apiUrl = '$urls/view_complaint/';
//
//       var response = await http.post(Uri.parse(apiUrl), body: {
//         'lid':lid
//       });
//       var jsonData = json.decode(response.body);
//
//       if (jsonData['status'] == 'ok') {
//         List<Map<String, dynamic>> tempList = [];
//         for (var item in jsonData['data']) {
//           tempList.add({
//             'date': item['date'].toString(),
//             'complaint': item['complaint'].toString(),
//             'photoproof': img + item['photoproof'].toString(),
//             'catogory': item['catogory'].toString(),
//             'priority': item['priority'].toString(),
//             'solved_status': item['solved_status'].toString(),
//             'latitude': item['latitude'].toString(),
//             'longitude': item['longitude'].toString(),
//             'place_name': item['place_name'].toString(),
//             'sub_authority': item['sub_authority'].toString(),
//
//           });
//         }
//         setState(() {
//           users = tempList;
//         });
//       }
//     } catch (e) {
//       print("Error fetching users: $e");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: ()async{
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>homepage()));
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('View Complaints'),
//           centerTitle: true,
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           foregroundColor: Colors.white,
//         ),
//         body: ListView.builder(
//           shrinkWrap: true,
//           physics: BouncingScrollPhysics(),
//           itemCount: users.length,
//           itemBuilder: (context, index) {
//             final user = users[index];
//             return Card(
//               margin: const EdgeInsets.all(10),
//               elevation: 5,
//               child: ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage(user['photoproof']),
//                   radius: 30,
//                 ),
//                 title: Text(user['solved_status'], style: TextStyle(fontWeight: FontWeight.bold)),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Date: ${user['date']}"),
//                     Text("Complaint: ${user['complaint']}"),
//                     Text("Category: ${user['catogory']}"),
//                     Text("priority: ${user['priority']}"),
//                     // Text("Latitude: ${user['latitude']}"),
//                     // Text("Longitude: ${user['longitude']}"),
//                     Text("Place Name: ${user['place_name']}"),
//                     Text("Sub Authority: ${user['sub_authority']}"),
//
//                     ElevatedButton(onPressed: () async {
//                       final Uri _url = Uri.parse(
//                         'https://www.google.com/maps/search/?api=1&query=${user['latitude']},${user['longitude']}',
//                       );
//
//                       if (!await launchUrl(_url)) {
//                       throw Exception('Could not launch $_url');
//                       }
//                     }, child: Text("Track"))
//
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'package:civileye/viewmore.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'homepage.dart';

void main() {
  runApp(const myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const view_complaint(),
    );
  }
}

class view_complaint extends StatefulWidget {
  const view_complaint({super.key});

  @override
  State<view_complaint> createState() => _view_complaintState();
}

class _view_complaintState extends State<view_complaint> {
  List<Map<String, dynamic>> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    viewUsers("");
  }

  Future<void> viewUsers(String searchValue) async {
    setState(() => isLoading = true);
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String img = sh.getString('img_url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String apiUrl = '$urls/view_complaint/';

      var response = await http.post(Uri.parse(apiUrl), body: {'lid': lid});
      var jsonData = json.decode(response.body);

      if (jsonData['status'] == 'ok') {
        List<Map<String, dynamic>> tempList = [];
        for (var item in jsonData['data']) {
          tempList.add({
            'id':item['id'].toString(),
            'date': item['date'].toString(),
            'complaint': item['complaint'].toString(),
            'photoproof': img + item['photoproof'].toString(),
            'priority': item['priority'].toString(),
            'solved_status': item['solved_status'].toString(),
            'latitude': item['latitude'].toString(),
            'longitude': item['longitude'].toString(),
            'place_name': item['place_name'].toString(),
            'sub_authority': item['sub_authority'].toString(),
          });
        }
        setState(() {
          users = tempList;
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error loading complaints')),
      );
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'in progress':
        return Colors.blue;
      case 'resolved':
      case 'solved':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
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
          leading: BackButton(
            onPressed: (){
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const homepage()),
                    (route) => false,
              );
            },
          ),
          title: const Text('My Complaints'),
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
        body: isLoading
            ? const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF00b4db),
            strokeWidth: 3,
          ),
        )
            : users.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.report_problem_outlined,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No complaints found',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: Status + Date
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _getStatusColor(user['solved_status'])
                                .withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            user['solved_status'],
                            style: TextStyle(
                              color: _getStatusColor(user['solved_status']),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Text(
                          user['date'],
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Photo Proof
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          user['photoproof'],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              height: 180,
                              color: Colors.grey[200],
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFF00b4db),
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 180,
                              color: Colors.grey[200],
                              child: const Center(
                                child: Icon(Icons.error, color: Colors.red),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Complaint Details
                    Text(
                      user['complaint'],
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1e3c72),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Category & Priority
                    Row(
                      children: [
                        // _buildTag(
                        //   label: user['catogory'],
                        //   color: const Color(0xFF2a5298),
                        // ),
                        const SizedBox(width: 12),
                        _buildTag(
                          label: user['priority'],
                          color: _getPriorityColor(user['priority']),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Location Info
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Color(0xFF00b4db), size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            user['place_name'],
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.account_balance,
                            color: Color(0xFF1e3c72), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Authority: ${user['sub_authority']}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Row(
                    //   children: [
                    //    ElevatedButton(onPressed: ()async{
                    //      SharedPreferences sh=await SharedPreferences.getInstance();
                    //      sh.setString("cid", user['id'].toString());
                    //      Navigator.push(context, MaterialPageRoute(builder: (context)=>Viewmore(title: '',)));
                    //    }, child: Icon(Icons.more_rounded))
                    //   ],
                    // ),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () async {
                          SharedPreferences sh = await SharedPreferences.getInstance();
                          sh.setString("cid", user['id'].toString());
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Viewmore(title: ''),
                            ),
                          );
                        },
                        icon: const Icon(Icons.more_horiz, size: 18),
                        label: const Text("View More"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 3,
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(height: 20),

                    const SizedBox(height: 20),

                    // Track on Map Button
                    // SizedBox(
                    //   width: double.infinity,
                    //   child: ElevatedButton.icon(
                    //     onPressed: () async {
                    //       final Uri mapUrl = Uri.parse(
                    //         'https://www.google.com/maps/search/?api=1&query=${user['latitude']},${user['longitude']}',
                    //       );
                    //       if (await canLaunchUrl(mapUrl)) {
                    //         await launchUrl(mapUrl, mode: LaunchMode.externalApplication);
                    //       } else {
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           const SnackBar(content: Text('Could not open map')),
                    //         );
                    //       }
                    //     },
                    //     icon: const Icon(Icons.map, size: 20),
                    //     label: const Text('View Location on Map'),
                    //     style: ElevatedButton.styleFrom(
                    //       backgroundColor: const Color(0xFF00b4db),
                    //       foregroundColor: Colors.white,
                    //       padding: const EdgeInsets.symmetric(vertical: 14),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(16),
                    //       ),
                    //       elevation: 4,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTag({required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}
