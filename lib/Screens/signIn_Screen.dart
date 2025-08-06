import 'dart:developer';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tellme/Controller/authentication.dart';
import 'package:tellme/Customs/customButton.dart';
import 'package:tellme/Screens/forgot_password.dart';

import '../Controller/language_change_controller.dart';
import '../Customs/textFormField.dart';
import '../Utils/Constants/MyColors.dart';
import '../Utils/short_message.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  FirebaseAuthentication authentication = FirebaseAuthentication();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  void _signIn() async {
    setState(() {
      isLoading = true;
    });

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    try {
      User? user =
          await authentication.signInWithEmailAndPassword(email, password);
      String systemLocale = PlatformDispatcher.instance.locale.languageCode;

      if (user != null) {
        log("SystemLocale is $systemLocale");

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
      } else {
        ShortMessageUtils.showError("Unexpected error. Please try again.");
      }
    } on FirebaseAuthException catch (e) {
      log("Code is ${e.code}");
      switch (e.code) {
        case 'user-not-found':
          ShortMessageUtils.showError("No account found for that email.");
          break;
        case 'wrong-password':
          ShortMessageUtils.showError("Incorrect password. Please try again.");
          break;
        case 'invalid-email':
          ShortMessageUtils.showError("Invalid email address.");
          break;
        case 'user-disabled':
          ShortMessageUtils.showError("This account has been disabled.");
          break;
        case 'too-many-requests':
          ShortMessageUtils.showError("Too many attempts. Try again later.");
          break;
        default:
          ShortMessageUtils.showError(
              "Error: ${e.message ?? 'Authentication failed.'}");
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
    emailController.dispose();
    passwordController.dispose();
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
                    controller: emailController,
                    hintText: "Enter Email",
                    labelText: "Enter Email",
                  ),
                  const SizedBox(height: 8),
                  TextFormFieldStyle(
                    hideshowButton: true,
                    obscureText: true,
                    controller: passwordController,
                    hintText: "Enter Password",
                    labelText: "Enter password",
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (builder) =>
                                      const ForgotPassword()));
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: MediaQuery.of(context).size.height / 50,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CustomButton(
                    isLoading: isLoading,
                    text: "Sign In",
                    onPress: () {
                      _signIn();
                    },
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
                      Text("create a new account",
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize:
                                  MediaQuery.of(context).size.height / 50)),
                      GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                                context, "/SignupScreen");
                          },
                          child: Text(
                            "Sing Up ",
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
