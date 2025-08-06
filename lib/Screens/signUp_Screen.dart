import 'dart:developer';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tellme/Controller/authentication.dart';
import 'package:tellme/Controller/get_from_firebase.dart';
import 'package:tellme/Customs/customButton.dart';

import '../Controller/language_change_controller.dart';
import '../Controller/upload_to_firebase.dart';
import '../Customs/textFormField.dart';
import '../Utils/Constants/MyColors.dart';
import '../Utils/short_message.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  UploadToFirebase uploadToFirebase = UploadToFirebase();
  GetFromFirebase getFromFirebase = GetFromFirebase();

  FirebaseAuthentication authentication = FirebaseAuthentication();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController createPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isLoading = false;

  void _signUp() async {
    setState(() {
      isLoading = true;
    });

    String username = userNameController.text.trim();
    String email = emailController.text.trim();
    String createPassword = createPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (createPassword != confirmPassword) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Error", style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.black,
            content: const Text(
                "Passwords do not match.\nPlease correct the password.",
                style: TextStyle(color: Colors.white)),
            actions: [
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child:
                      const Text("OK", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          );
        },
      );
      setState(() {
        isLoading = false;
      });
      return;
    }

    try {
      User? user = await authentication.signUpWithEmailAndPassword(
          email, createPassword);

      if (user != null) {
        String systemLocale = PlatformDispatcher.instance.locale.languageCode;

        Locale newLocale = switch (systemLocale) {
          "es" => const Locale("es"),
          "ru" => const Locale("ru"),
          "it" => const Locale("it"),
          "hi" => const Locale("hi"),
          "fr" => const Locale("fr"),
          "de" => const Locale("de"),
          "zh" => const Locale("zh"),
          _ => const Locale("en"),
        };

        final languageController =
            Provider.of<LanguageChangeController>(context, listen: false);
        languageController.languageChange(newLocale);

        await Future.delayed(const Duration(milliseconds: 50));
        Navigator.pushReplacementNamed(context, "/homePage");
        uploadToFirebase.uploadUser(username, email);
        getFromFirebase.getUserFromFirestore();
      } else {
        ShortMessageUtils.showError("Unknown error occurred. Try again.");
      }
    } on FirebaseAuthException catch (e) {
      log("Coming here $e");
      switch (e.code) {
        case 'email-already-in-use':
          ShortMessageUtils.showError("This email is already in use.");
          break;
        case 'invalid-email':
          ShortMessageUtils.showError("This email address is invalid.");
          break;
        case 'weak-password':
          ShortMessageUtils.showError(
              "Password is too weak. Try something stronger.");
          break;
        case 'operation-not-allowed':
          ShortMessageUtils.showError(
              "Email/password accounts are not enabled.");
          break;
        default:
          ShortMessageUtils.showError(
              "Error: ${e.message ?? 'Something went wrong.'}");
          break;
      }
    } catch (e) {
      ShortMessageUtils.showError("Unexpected error: ${e.toString()}");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    createPasswordController.dispose();
    confirmPasswordController.dispose();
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
              child: ListView(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Image.asset(
                    "assets/Images/logo_talking.png",
                    height: 130,
                    width: 130,
                  ),
                  const SizedBox(height: 30),
                  TextFormFieldStyle(
                    controller: userNameController,
                    hintText: "Enter Username",
                    labelText: "Enter Username",
                  ),
                  const SizedBox(height: 8),
                  TextFormFieldStyle(
                    controller: emailController,
                    hintText: "Enter Email",
                    labelText: "Enter Email",
                  ),
                  const SizedBox(height: 8),
                  TextFormFieldStyle(
                    hideshowButton: true,
                    obscureText: true,
                    controller: createPasswordController,
                    hintText: "Create Password",
                    labelText: "Create password",
                  ),
                  const SizedBox(height: 8),
                  TextFormFieldStyle(
                    hideshowButton: true,
                    obscureText: true,
                    controller: confirmPasswordController,
                    hintText: "Confirm Password",
                    labelText: "Confirm Password",
                  ),
                  const SizedBox(
                    height: 26,
                  ),
                  CustomButton(
                    text: "Sign Up",
                    onPress: () {
                      _signUp();
                    },
                    isLoading: isLoading,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  Padding(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.2,
                        right: MediaQuery.of(context).size.width * 0.2),
                    child: const Divider(
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account",
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize:
                                  MediaQuery.of(context).size.height / 50)),
                      GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                                context, "/SignInScreen");
                          },
                          child: Text(
                            "Sing In ",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.height / 51),
                          )),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
