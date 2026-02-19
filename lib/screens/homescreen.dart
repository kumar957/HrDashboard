import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final bg = const Color(0xFFF6F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.blueGrey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_outlined),
            label: "Directory",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Inbox",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topbar(),
              const SizedBox(height: 16),
              _statGrid(),
              const SizedBox(height: 16),
              _tabs(),
              const SizedBox(height: 16),
              _attendanceCard(),
              const SizedBox(height: 16),
              _departmentSplit(),
              const SizedBox(height: 16),
              _UpcomingEvents(),
              const SizedBox(height: 16),

            ],
          ),
        ),
      ),
    );
  }

//   TOP BAR...
  Widget _topbar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search Bar . . .',
              prefixIcon: const Icon(Icons.search),
              prefixIconColor: Colors.grey,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 6,
        ),
        Stack(
          children: const [
            CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/img/person.jpg'),
            ),
            Positioned(
                right: 2,
                bottom: 2,
                child: CircleAvatar(
                  radius: 5,
                  backgroundColor: Colors.green,
                ))
          ],
        )
      ],
    );
  }

  // INSIDE CARD DETAILS...
  Widget _statGrid() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      shrinkWrap: true,
      children: [
        _statcard(
          "TOTAL STAFF",
          "1,248",
          "+12 this month",
          Colors.cyan.shade50,
          Icons.people,
          Colors.cyan,
        ),
        _statcard("PRESENT TODAY", "1,102", "", Colors.green.shade50,
            Icons.how_to_reg_outlined, Colors.green, 0.75),
        _statcard(
          "ON LEAVE",
          "45",
          "8 Pending Approval",
          Colors.purple.shade50,
          Icons.calendar_today,
          Colors.purple,
        ),
        _statcard("PAYROLL", "PROCESSED", "Aug 2023 cycle",
            Colors.orange.shade50, Icons.credit_card, Colors.orange),
      ],
    );
  }

//card
  Widget _statcard(String title, String value, String sub, Color bg,
      IconData icon, Color iconColor,
      [double? progress]) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sub,
            style: TextStyle(fontSize: 10, color: iconColor),
          ),
          if (progress != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                backgroundColor: iconColor.withOpacity(0.05),
                valueColor: AlwaysStoppedAnimation(iconColor),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _tabs() {
    return Row(
      children: [
        _tabButton('Employees', true),
        _tabButton('Attendance', false),
        _tabButton('Leave Request', false),
      ],
    );
  }

  Widget _tabButton(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 17),
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: active ? Colors.deepPurpleAccent : Colors.grey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
            color: active ? Colors.white : Colors.white,
            fontWeight: FontWeight.bold),
      ),
    );
  }
  Widget _attendanceCard(){
    return _card(
      child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Attendance Trends',style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Chip(label: Text('Last 6 Month')),
            ],
          ),
          SizedBox(height: 120,),
          Center(child: Text('Child Area'),),
        ],
      )
    );
  }

  Widget _card({required Widget child}){
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
      child: child,
    );
  }

  Widget _departmentSplit() {
    return _card(
      child: Row(
        children: [
          SizedBox(
            height: 140,
            width: 140,
            child: PieChart(
              PieChartData(sections: [
                PieChartSectionData(value: 45, color: Colors.cyan, radius: 20),
                PieChartSectionData(value: 25, color: Colors.orange, radius: 20),
                PieChartSectionData(value: 30, color: Colors.green, radius: 20),
              ]),
            ),
          ),
          const SizedBox(width: 20),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Engineering 45%",style: TextStyle(color: Colors.cyan),),
              Text("Sales 25%",style: TextStyle(color: Colors.deepOrange),),
              Text("Operations 30%",style: TextStyle(color: Colors.green),),
            ],
          )
        ],
      ),
    );
  }
  Widget _UpcomingEvents(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Upcoming Events',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),
        ),
        const SizedBox(height: 10,),
        _eventtitle('Aug 24','Town Hall Meeting','Conference Room A - 10.00 AM',),
        _eventtitle('Sep 21,','Q3 Reviews Start','All Departments'),
      ],
    );
  }
  Widget _eventtitle(String date,String title,String sub){
    return _card(
        child:ListTile(
            leading: CircleAvatar(child: Text(date.split('')[0])),
          title: Text(title),
          subtitle: Text(sub),
          trailing: const Icon(Icons.chevron_right),
    )
    );
  }
}
