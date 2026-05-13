// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'CSV Chatbot',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(useMaterial3: true),
//       home: const ChatScreen(),
//     );
//   }
// }
//
// /* ================= CHAT SCREEN ================= */
//
// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen>
//     with TickerProviderStateMixin {
//   final TextEditingController _textController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//   final List<ChatMessage> _messages = [];
//
//   bool _isTyping = false;
//   bool _isLoading = false;
//
//   late AnimationController _typingController;
//
//   @override
//   void initState() {
//     super.initState();
//     _typingController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat();
//
//     _messages.add(ChatMessage(
//       text: "Hello 👋 I’m your CSV-based assistant. Ask me anything!",
//       isUser: false,
//       timestamp: DateTime.now(),
//     ));
//   }
//
//   @override
//   void dispose() {
//     _typingController.dispose();
//     _textController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   /* ================= API CALL ================= */
//
//   Future<void> sendChatbotMessage() async {
//     String userQuestion = _textController.text.trim();
//
//     if (userQuestion.isEmpty) {
//       Fluttertoast.showToast(msg: 'Please enter a question');
//       return;
//     }
//
//     // Add user message
//     setState(() {
//       _messages.add(ChatMessage(
//         text: userQuestion,
//         isUser: true,
//         timestamp: DateTime.now(),
//       ));
//       _isLoading = true;
//       _isTyping = true;
//     });
//
//     _textController.clear();
//     await _scrollToBottom();
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url') ?? '';
//
//       if (url.isEmpty) {
//         Fluttertoast.showToast(msg: 'Server URL not set');
//         return;
//       }
//
//       final uri = Uri.parse('$url/chatbot/');
//       final response = await http.post(
//         uri,
//         body: {'question': userQuestion},
//       );
//
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//
//         setState(() {
//           _messages.add(ChatMessage(
//             text: data['answer'] ??
//                 "Sorry, I couldn't understand your question.",
//             isUser: false,
//             timestamp: DateTime.now(),
//           ));
//         });
//       } else {
//         _addErrorMessage("Server error occurred");
//       }
//     } catch (e) {
//       _addErrorMessage("Unable to connect to server");
//     } finally {
//       setState(() {
//         _isLoading = false;
//         _isTyping = false;
//       });
//     }
//
//     await _scrollToBottom();
//   }
//
//   void _addErrorMessage(String msg) {
//     setState(() {
//       _messages.add(ChatMessage(
//         text: msg,
//         isUser: false,
//         isError: true,
//         timestamp: DateTime.now(),
//       ));
//     });
//   }
//
//   Future<void> _scrollToBottom() async {
//     await Future.delayed(const Duration(milliseconds: 100));
//     if (_scrollController.hasClients) {
//       _scrollController.animateTo(
//         _scrollController.position.maxScrollExtent + 120,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   /* ================= UI ================= */
//
//   Widget _typingIndicator() {
//     return const Padding(
//       padding: EdgeInsets.all(16),
//       child: Row(
//         children: [
//           CircleAvatar(child: Icon(Icons.smart_toy)),
//           SizedBox(width: 10),
//           Text("Typing..."),
//         ],
//       ),
//     );
//   }
//
//   Widget _messageBubble(ChatMessage msg) {
//     return Align(
//       alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: msg.isUser
//               ? Colors.indigo
//               : msg.isError
//               ? Colors.red.shade100
//               : Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Text(
//           msg.text,
//           style: TextStyle(
//             color: msg.isUser ? Colors.white : Colors.black87,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _inputArea() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       color: Colors.white,
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _textController,
//               onSubmitted: (_) => sendChatbotMessage(),
//               decoration: const InputDecoration(
//                 hintText: "Ask something...",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           FloatingActionButton(
//             onPressed: sendChatbotMessage,
//             child: _isLoading
//                 ? const CircularProgressIndicator(color: Colors.white)
//                 : const Icon(Icons.send),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("CSV Chatbot")),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               itemCount: _messages.length + (_isTyping ? 1 : 0),
//               itemBuilder: (context, index) {
//                 if (_isTyping && index == _messages.length) {
//                   return _typingIndicator();
//                 }
//                 return _messageBubble(_messages[index]);
//               },
//             ),
//           ),
//           _inputArea(),
//         ],
//       ),
//     );
//   }
// }
//
// /* ================= MODEL ================= */
//
// class ChatMessage {
//   final String text;
//   final bool isUser;
//   final DateTime timestamp;
//   final bool isError;
//
//   ChatMessage({
//     required this.text,
//     required this.isUser,
//     required this.timestamp,
//     this.isError = false,
//   });
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CSV Chatbot',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1e3c72),
          primary: const Color(0xFF1e3c72),
          secondary: const Color(0xFF00b4db),
          background: const Color(0xFFF8F9FA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const ChatScreen(),
    );
  }
}

/* ================= CHAT SCREEN ================= */

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  bool _isTyping = false;
  bool _isLoading = false;

  late AnimationController _typingController;

  @override
  void initState() {
    super.initState();
    _typingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _messages.add(ChatMessage(
      text: "Hello 👋 I'm your Chat Assistant.\nAsk me anything about your data!",
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  @override
  void dispose() {
    _typingController.dispose();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /* ================= API CALL ================= */

  Future<void> sendChatbotMessage() async {
    String userQuestion = _textController.text.trim();

    if (userQuestion.isEmpty) {
      Fluttertoast.showToast(msg: 'Please type a question');
      return;
    }

    setState(() {
      _messages.add(ChatMessage(
        text: userQuestion,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isLoading = true;
      _isTyping = true;
    });

    _textController.clear();
    await _scrollToBottom();

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url') ?? '';

      if (url.isEmpty) {
        Fluttertoast.showToast(msg: 'Server URL not configured');
        return;
      }

      final uri = Uri.parse('$url/chatbot/');
      final response = await http.post(
        uri,
        body: {'question': userQuestion},
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        String answer = data['answer'] ?? "Sorry, I couldn't process your question.";

        setState(() {
          _messages.add(ChatMessage(
            text: answer,
            isUser: false,
            timestamp: DateTime.now(),
          ));
        });
      } else {
        _addErrorMessage("Server responded with error");
      }
    } catch (e) {
      _addErrorMessage("Connection failed. Please check your server.");
    } finally {
      setState(() {
        _isLoading = false;
        _isTyping = false;
      });
      await _scrollToBottom();
    }
  }

  void _addErrorMessage(String msg) {
    setState(() {
      _messages.add(ChatMessage(
        text: msg,
        isUser: false,
        isError: true,
        timestamp: DateTime.now(),
      ));
    });
  }

  Future<void> _scrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  /* ================= UI ================= */

  Widget _typingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF2a5298).withOpacity(0.15),
            child: const Icon(Icons.smart_toy, color: Color(0xFF2a5298)),
          ),
          const SizedBox(width: 12),
          const Text(
            "Thinking...",
            style: TextStyle(
              color: Color(0xFF2a5298),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageBubble(ChatMessage msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: msg.isUser
              ? const Color(0xFF1e3c72)
              : msg.isError
              ? Colors.red.shade50
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: msg.isError
              ? Border.all(color: Colors.red.shade300, width: 1)
              : null,
          boxShadow: [
            if (!msg.isUser && !msg.isError)
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: msg.isUser ? Colors.white : Colors.black87,
            height: 1.4,
            fontSize: 15.5,
          ),
        ),
      ),
    );
  }

  Widget _inputArea() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade200),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              textCapitalization: TextCapitalization.sentences,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) {
                if (!_isLoading) sendChatbotMessage();
              },
              decoration: InputDecoration(
                hintText: "Ask about your CSV data...",
                hintStyle: TextStyle(color: Colors.grey[500]),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            mini: true,
            backgroundColor: const Color(0xFF00b4db),
            foregroundColor: Colors.white,
            elevation: 4,
            onPressed: _isLoading ? null : sendChatbotMessage,
            child: _isLoading
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            )
                : const Icon(Icons.send_rounded),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CSV Chat Assistant"),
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
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _typingIndicator();
                }
                return _messageBubble(_messages[index]);
              },
            ),
          ),
          _inputArea(),
        ],
      ),
    );
  }
}

/* ================= MODEL ================= */

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isError;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isError = false,
  });
}
