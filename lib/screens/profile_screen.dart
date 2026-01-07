import 'package:flutter/material.dart';
import '../user_session.dart';
import 'login_screen.dart';
import 'order_history_screen.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = UserSession.currentUser;

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        title: Text("Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blueAccent.withOpacity(0.1),
              child: Icon(Icons.person, size: 70, color: Colors.blueAccent),
            ),
            SizedBox(height: 16),
            Text(user?['name'] ?? "Guest User", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(user?['email'] ?? "No email", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 32),
            _buildProfileOption(context, Icons.history, "Order History"),
            SizedBox(height: 20),
            _buildProfileOption(context, Icons.logout, "Logout", textColor: Colors.red, isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, IconData icon, String title, {Color textColor = Colors.black, bool isLogout = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: textColor == Colors.red ? Colors.red : Colors.blueAccent),
        title: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          if (isLogout) {
            UserSession.logout();
            Navigator.pushAndRemoveUntil(
              context, 
              MaterialPageRoute(builder: (_) => LoginScreen()),
              (route) => false,
            );
          } else if (title == "Order History") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => OrderHistoryScreen()),
            );
          }
        },
      ),
    );
  }
}
