import 'package:class_work_tree/common/delete_alert_common.dart';
import 'package:class_work_tree/common/custom_snackbar_common.dart';
import 'package:material_ui/material_ui.dart';

class StudentsDetailsPage extends StatefulWidget {
  const StudentsDetailsPage({super.key});

  @override
  State<StudentsDetailsPage> createState() => _StudentsDetailsPageState();
}

class _StudentsDetailsPageState extends State<StudentsDetailsPage> {
  List<Map<String, dynamic>> students = [
    {'name': 'Ram Sharma', 'age': 20, 'address': 'Bhaktapur'},
    {'name': 'Sita Thapa', 'age': 21, 'address': 'Kathmandu'},
    {'name': 'Hari Rai', 'age': 19, 'address': 'Lalitpur'},
    {'name': 'Anita Karki', 'age': 22, 'address': 'Pokhara'},
    {'name': 'Bikash Gurung', 'age': 20, 'address': 'Chitwan'},
    {'name': 'Pooja Tamang', 'age': 21, 'address': 'Dharan'},
    {'name': 'Rohan Shrestha', 'age': 23, 'address': 'Banepa'},
    {'name': 'Nisha Adhikari', 'age': 19, 'address': 'Hetauda'},
    {'name': 'Suman Basnet', 'age': 22, 'address': 'Butwal'},
    {'name': 'Riya Joshi', 'age': 20, 'address': 'Kirtipur'},
    {'name': 'Aakash Bhandari', 'age': 24, 'address': 'Biratnagar'},
    {'name': 'Neha Maharjan', 'age': 21, 'address': 'Kirtipur'},
    {'name': 'Prakash Magar', 'age': 23, 'address': 'Dhulikhel'},
    {'name': 'Anjali Pandey', 'age': 20, 'address': 'Pokhara'},
    {'name': 'Bibhor Lama', 'age': 22, 'address': 'Bhaktapur'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.all(8),
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Full Name')),
                  DataColumn(label: Text('Age')),
                  DataColumn(label: Text('Address')),
                  DataColumn(label: Text('Action')),
                ],
                rows: [
                  for (int i = 0; i < students.length; i++)
                    DataRow(
                      cells: [
                        DataCell(Text(students[i]['name'])),
                        DataCell(Text('${students[i]['age']}')),
                        DataCell(Text(students[i]['address'])),
                        DataCell(
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              bool confirm = await DeleteAlert.show(context);
                              if (!context.mounted) return;
                              if (confirm) {
                                setState(() {
                                  students.removeAt(i);
                                });
                                CustomSnackBar.show(
                                  context,
                                  'Deleted ${students[i]['name']} information',
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
