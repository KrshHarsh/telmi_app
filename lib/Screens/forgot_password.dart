import 'package:flutter/material.dart';

import '../Controller/authentication.dart';
import '../Customs/customButton.dart';
import '../Customs/textFormField.dart';
import '../Utils/Constants/MyColors.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  FirebaseAuthentication authentication = FirebaseAuthentication();

  Future<void> forgotPassword() async {
    try {
      setState(() {
        isLoading = true;
      });
      await authentication.forgotPassword(emailController.text);
      Navigator.pop(context);
    } catch (e) {
      print("Error is $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                gradient: Mycolors.backgroundGradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.04),

                  // Circular Back Button
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white24, // Light transparent background
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                  Center(
                    child: Image.asset("assets/Images/logo_talking.png",
                        height: 130, width: 130),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      "Forgot password? Enter your email to reset it.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: MediaQuery.of(context).size.height / 50,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: TextFormFieldStyle(
                      controller: emailController,
                      hintText: "Enter Email",
                      labelText: "Enter Email",
                    ),
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: CustomButton(
                      isLoading: isLoading,
                      text: "Forgot Password",
                      onPress: () {
                        forgotPassword();
                      },
                    ),
                  ),

                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
