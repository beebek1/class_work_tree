import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();

  double result = 0;
  final _globalKey = GlobalKey<FormState>();
  final _gap = SizedBox(height: 8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: Column(
            children: [
              TextFormField(
                controller: radiusController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the radius of the circle",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "please enter a valid value right there sir";
                  }
                  return null;
                },
              ),
              _gap,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_globalKey.currentState!.validate()) {
                      final radius = double.parse(radiusController.text.trim());

                      setState(() {
                        result = 3.14 * radius * radius;
                      });
                    }
                  },
                  child: Text("Find now"),
                ),
              ),
              _gap,
              Text(
                "The area of the Circle is $result",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
