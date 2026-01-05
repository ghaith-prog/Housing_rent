import 'package:flutter/material.dart';
class Mytextfield extends StatefulWidget {
  final String text;
  final Icon icon;
  final TextInputType keyboardtype; // Default keyboard type
  final TextEditingController controller;
  const Mytextfield({
    super.key,
    required this.keyboardtype,
    required this.text,
    required this.icon,
    required this.controller,
  });

  @override
  _MytextfieldState createState() => _MytextfieldState();
}

class _MytextfieldState extends State<Mytextfield> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType:widget.keyboardtype,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (value) {
        FocusScope.of(context).unfocus();
      },
      obscureText: (widget.text == 'Password' || widget.text == 'Confirm Password') ? !isPasswordVisible : false, // Toggle password visibility
      decoration: InputDecoration(
        hintText: widget.text,
        hintStyle: TextStyle(fontWeight: FontWeight.w200),
        prefixIcon: widget.icon,
        suffixIcon: (widget.text == 'Password' || widget.text == 'Confirm Password')
            ? IconButton(
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.blueAccent),
        ),
        fillColor: Colors.grey[50], // Light background for input field
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
      ),
    );
  }
}