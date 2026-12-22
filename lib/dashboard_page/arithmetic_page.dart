import 'package:class_work_tree/models/arithmetic_model.dart';
import 'package:class_work_tree/widgets/my_button_widget.dart';
import 'package:class_work_tree/widgets/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  // controller
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  String? result;
  final _gap = SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;
    double first = double.parse(firstController.text);
    double second = double.parse(secondController.text);

    // Business logic
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );
    final answer = arithmeticModel.calculate(operator);
    setState(() {
      if (answer == null) {
        result = operator == "/"
            ? " bro seriously ?? cannot divide by Zero "
            : "unknown Opearator";
      } else {
        result = "$answer";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormField(
                  controller: firstController,
                  labelText: "Enter the first number ",
                  prefixIcon: Icon(Icons.filter_1),
                  suffixIcon: Icon(Icons.clear),
                ),
                _gap,
                MyTextFormField(
                  controller: secondController,
                  labelText: "Enter the second number",
                  prefixIcon: Icon(Icons.filter_2),
                  suffixIcon: Icon(Icons.clear),
                ),
                _gap,
                MyTextFormField(
                  controller: noteController,
                  labelText: "Send Encrypted suggestion to us (in number)",
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.visibility),
                  isPassword: true,
                ),
                _gap,

                MyButton(text: "Addition", onPressed: () => calculate('+')),
                _gap,
                MyButton(text: "Subtract", onPressed: () => calculate('-')),
                _gap,
                MyButton(text: "Multiply", onPressed: () => calculate('*')),
                _gap,
                MyButton(text: "Division", onPressed: () => calculate('/')),
                _gap,
                Text(
                  "Result : $result",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
