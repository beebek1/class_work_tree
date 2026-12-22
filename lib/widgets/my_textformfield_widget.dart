import 'package:material_ui/material_ui.dart';

class MyTextFormField extends StatefulWidget {
  const MyTextFormField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
    required this.suffixIcon,
    this.isPassword = false,
  });

  final TextEditingController controller;
  final String labelText;
  final Widget prefixIcon;
  final Widget suffixIcon;
  final bool isPassword;

  @override
  State<MyTextFormField> createState() => _MyTextFormFieldState();
}

class _MyTextFormFieldState extends State<MyTextFormField> {
  bool isObscure = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: isObscure,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 205, 217, 127),
        labelText: widget.labelText,
        border: OutlineInputBorder(),
        prefixIcon: widget.prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 232, 145, 15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 232, 145, 15),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 79, 1, 248),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 79, 1, 248),
          ),
        ),
        suffixIcon: IconButton(
          onPressed: () {
            if (widget.isPassword) {
              setState(() {
                isObscure = !isObscure;
              });
            } else {
              widget.controller.clear();
            }
          },
          icon: widget.suffixIcon,
        ),
      ),
      cursorColor: const Color.fromARGB(255, 232, 145, 15),
      validator: (value) {
        if (widget.isPassword) return null;
        if (value == null || value.isEmpty) {
          return "please enter a number";
        }
        return null;
      },
    );
  }
}
