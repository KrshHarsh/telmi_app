import 'package:flutter/material.dart';

class TextFormFieldStyle extends StatefulWidget {
  TextFormFieldStyle({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.controller,
    this.obscureText = false,
    this.hideshowButton = false,
  });

  final String hintText;
  final String labelText;
   bool obscureText;
  final bool hideshowButton;
  final TextEditingController controller;

  @override
  State<TextFormFieldStyle> createState() => _TextFormFieldStyleState();
}

class _TextFormFieldStyleState extends State<TextFormFieldStyle> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10, right: 10),
      child: TextFormField(
        obscureText: widget.obscureText,
        style: TextStyle(color: Colors.white),
        controller: widget.controller,
        cursorColor: Colors.white,
        decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
                width: 1,
              ),
            ),
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Colors.white),
            labelText: widget.labelText,
            labelStyle: TextStyle(color: Colors.white),
            suffixIcon: widget.hideshowButton
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        widget.obscureText = !widget.obscureText;
                      });

                    },
                    icon: Icon(
                      widget.obscureText ? Icons.visibility_off : Icons.visibility,
                      color: Colors.white70,
                    ))
                : null),
      ),
    );
  }
}
