import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principleController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  double result = 0;
  final _gap = SizedBox(height: 9);
  final _globalKey = GlobalKey<FormState>();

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
                controller: principleController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the principle",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter valid value right there sir";
                  }
                  return null;
                },
              ),
              _gap,
              TextFormField(
                controller: timeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the time",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter valid value right there sir";
                  }
                  return null;
                },
              ),
              _gap,
              TextFormField(
                controller: rateController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter the rate",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter valid value right there sir";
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
                      final principle = double.parse(
                        principleController.text.trim(),
                      );
                      final time = double.parse(timeController.text.trim());
                      final rate = double.parse(rateController.text.trim());

                      setState(() {
                        result = (principle * time * rate) / 100;
                      });
                    }
                  },
                  child: Text("Calculate SI"),
                ),
              ),
              _gap,
              Text(
                "Your SI is $result",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
