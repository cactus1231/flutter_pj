import 'package:flutter/material.dart';
import 'package:flutter_pj/app_color.dart';

class AppDashboard extends StatelessWidget {
  const AppDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgHome,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/images/user_logo.png'),
          ),
        ),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFF4EC5B8),
              child: Text("B", style: TextStyle(color: Colors.white)),
            ),
            SizedBox(width: 8),
            Text(
              "iSHOP",
              style: TextStyle(
                color: Color(0xFF4EC5B8),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/images/key_icon.png', width: 24),
          ),
          SizedBox(width: 12),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/images/menu_icon.png', width: 24),
          ),
          SizedBox(width: 12),
        ],
      ),
      body: Container(
        color: AppColors.bgHome,
        child: Stack(
          children: <Widget>[
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Color(0xFF4EC5B8),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
            ),
            ListView(
              padding: EdgeInsets.fromLTRB(10, 0, 10, 10),
              children: <Widget>[
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    cardBox("Living room", 'assets/images/living_room.png'),
                    cardBox("Desk lamp", 'assets/images/light.png'),
                    cardBox("Garage door", 'assets/images/light.png'),
                    cardBox("Kids room", 'assets/images/kid_room.png'),
                    cardBox("DHT 12", 'assets/images/light.png'),
                    cardBox("Backyard lights", 'assets/images/light.png'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF4EC5B8),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.devices), label: "Devices"),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: "Automation",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notifications",
          ),
        ],
      ),
    );
  }

  Widget cardBox(String title, String imagePath) {
    return SizedBox(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4EC5B8), Color(0xFF81E6D9)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Image.asset(imagePath, width: 40, height: 40),
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: Color(0xFF4EC5B8),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
