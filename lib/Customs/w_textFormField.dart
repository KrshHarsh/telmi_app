import 'package:flutter/material.dart';

class WTextFormFieldStyle extends StatefulWidget {
  WTextFormFieldStyle({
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
  State<WTextFormFieldStyle> createState() => _WTextFormFieldStyleState();
}

class _WTextFormFieldStyleState extends State<WTextFormFieldStyle> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.2,
          right: MediaQuery.of(context).size.width * 0.2),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.5,
        height: MediaQuery.of(context).size.height * 0.12,
        child: TextFormField(
          textAlign: TextAlign.start,
          obscureText: widget.obscureText,
          style: TextStyle(color: Colors.white,
          fontSize: MediaQuery.of(context).size.width /20,
          letterSpacing: -1,
          ),
          controller: widget.controller,
          cursorColor: Colors.white,
          keyboardType: TextInputType.text,
          cursorHeight: MediaQuery.of(context).size.height * 0.02,
          cursorWidth: MediaQuery.of(context).size.width * 0.001,
          maxLines: 1,


          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.white,
              ),
            ),
            // hintText: widget.hintText,
            hintStyle: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.height * 0.04,
            ),
            labelText: widget.labelText,
            labelStyle: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.height * 0.04,
            ),
              suffixIcon: widget.hideshowButton
                  ? IconButton(
                  onPressed: () {
                    setState(() {
                      widget.obscureText = !widget.obscureText;
                    });

                  },
                  icon: Icon(
                    widget.obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white70,size: MediaQuery.of(context).size.width /17,
                  ))
                  : null
          ),
        ),
      ),
    );
  }
}
