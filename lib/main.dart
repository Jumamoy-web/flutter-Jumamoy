import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom User Cards',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: UserListScreen(),
    );
  }
}

class UserListScreen extends StatefulWidget {
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // List of dummy usernames to display
  final List<String> userNames = ['AJ MAISOG', 'AJ GAHI', 'AJ MAUTGANON', 'AJ MAPAGMAHAL', 'AJ BOY'];
  List<String> visibleNames = [];

  void updateDisplayedList(List<String> newList) {
    setState(() {
      visibleNames.clear();
      visibleNames.addAll(newList);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile List'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: () {
                updateDisplayedList(userNames);
              },
              icon: Icon(Icons.refresh),
              label: Text('Refresh List'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              ),
            ),
            SizedBox(height: 25),
            
            // List of user cards
            Expanded(
              child: ListView.builder(
                itemCount: visibleNames.length,
                itemBuilder: (context, idx) {
                  final userName = visibleNames[idx];
                  return UserCard(userName: userName);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Widget for User Card
class UserCard extends StatelessWidget {
  final String userName;

  UserCard({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 6,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.teal.shade200,
          child: Text(
            userName[0],
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          userName,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text('Tap to explore more'),
        trailing: Icon(Icons.arrow_forward_ios, size: 20),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Loading ${userName}\'s profile...')),
          );
        },
      ),
    );
  }
}
