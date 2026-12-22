import 'package:class_work_tree/dashboard_page/area_of_circle_page.dart';
import 'package:class_work_tree/dashboard_page/arithmetic_page.dart';
import 'package:class_work_tree/dashboard_page/simple_interest_page.dart';
import 'package:class_work_tree/dashboard_page/students_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  List<String> appBarHeading = [
    'Arithmetic Operation Handler',
    'Area of Circle Finder',
    'Simple Interest Calculator',
    'Student Details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appBarHeading[selectedIndex],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1f7a8c),
      ),
      body: [
        ArithmeticPage(),
        AreaOfCirclePage(),
        SimpleInterestPage(),
        StudentsDetailsPage(),
      ][selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color.fromARGB(255, 213, 211, 211),
        backgroundColor: const Color(0xFF1f7a8c),
        type: BottomNavigationBarType.fixed,

        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle Area',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Details'),
        ],
      ),
    );
  }
}
