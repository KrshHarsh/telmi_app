import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tellme/Controller/authentication.dart';
import 'package:tellme/Customs/w_customButton.dart';

import '../../Customs/w_textFormField.dart';
import '../../Utils/Constants/MyColors.dart';

class WSignInScreen extends StatefulWidget {
  WSignInScreen({super.key});

  @override
  State<WSignInScreen> createState() => _WSignInScreenState();
}

class _WSignInScreenState extends State<WSignInScreen> {
  FirebaseAuthentication authentication = FirebaseAuthentication();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void _singIn() async{
    String email = emailController.text;
    String password = passwordController.text;
    User? user = await authentication.signInWithEmailAndPassword(email, password);
    if(user != null){
      print("SignIp Successfully");
      Navigator.pushReplacementNamed(context, "/whomePage");
    }else{
      print("Error Occur");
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
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  Image.asset("assets/Images/logo_talking.png",height: MediaQuery.of(context).size.height * 0.25,width: MediaQuery.of(context).size.width * 0.25,),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  WTextFormFieldStyle(
                    controller: emailController,
                    hintText: "Enter Email", labelText: "Enter Email",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  WTextFormFieldStyle(
                    hideshowButton: true,
                    obscureText: true,
                    controller: passwordController,
                    hintText: "Enter Password", labelText: "Enter password",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  WCustomButton(text: "Sign In", onPress: () {
                    _singIn();
                  },),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  Padding(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.2,
                        right: MediaQuery.of(context).size.width * 0.2
                    ),
                    child: Divider(color: Colors.white,height: 1,),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("create a new account", style: TextStyle(color: Colors.white70,fontSize: MediaQuery.of(context).size.height / 22)),
                      GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, "/wSignupScreen");
                          },
                          child: Text("Sing Up ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height / 23),)),
                    ],),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.5),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
