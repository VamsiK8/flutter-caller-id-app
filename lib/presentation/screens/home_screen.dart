import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_state/phone_state.dart';
import 'package:overlay_support/overlay_support.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, Map<String, String>> contacts = {
    "+919573812294": {
      "name": "Vamsi K",
      "image": "https://i.pravatar.cc/150?img=3",
    },
  };

  Future<void> requestPermissions() async {
    await Permission.phone.request();
  }

  @override
  void initState() {
    super.initState();
    requestPermissions();
    _listenCalls();
  }

  void _listenCalls() {
    try {
      PhoneState.stream.listen((event) {
        if (event.status == PhoneStateStatus.CALL_INCOMING) {
          String number = event.number ?? "";
          if (number.isEmpty) {
            _showBanner("Unknown", "", "No Number");
            return;
          }

          if (contacts.containsKey(number)) {
            final contact = contacts[number]!;

            _showBanner(contact["name"]!, contact["image"]!, number);
          } else {
            _showBanner("Unknown", "", number);
          }
        }
      });
    } catch (e) {
      print("Error detecting call: $e");
    }
  }

  void _showBanner(String name, String image, String number) {
    showSimpleNotification(
      Row(
        children: [
          CircleAvatar(
            backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
            child: image.isEmpty ? Icon(Icons.person) : null,
          ),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(number),
            ],
          ),
        ],
      ),

      background: Colors.green,
      duration: Duration(seconds: 5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Caller ID App")),
      body: Center(child: Text("Waiting for calls...")),
    );
  }
}
