import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tellme/Customs/w_customButton.dart';

import '../../Controller/authentication.dart';
import '../../Customs/w_textFormField.dart';
import '../../Utils/Constants/MyColors.dart';

class WSignupScreen extends StatefulWidget {
  const WSignupScreen({super.key});

  @override
  State<WSignupScreen> createState() => _WSignupScreenState();
}

class _WSignupScreenState extends State<WSignupScreen> {
  FirebaseAuthentication authentication = FirebaseAuthentication();
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController createPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  void _singUp() async{
    String username = userNameController.text;
    String email = emailController.text;
    String createPassword = createPasswordController.text;
    String confirmPassword = confirmPasswordController.text;
    if(createPassword == confirmPassword){
      User? user = await authentication.signUpWithEmailAndPassword(email, createPassword);
      if(user != null){
        print("SignUp Successfully");
        Navigator.pushReplacementNamed(context, "/whomePage");
      }else{
        print("Error Occur");
      }
    }else{
      showDialog(context: context, builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Error", style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.black,
          content: Text("Password do not match \nPlease correct Passowrd",style: TextStyle(color: Colors.white)),

          actions: [
            Center(
              child: TextButton(onPressed: () {
                Navigator.of(context).pop();
              }, child: Text("OK",style: TextStyle(color: Colors.white))),
            )
          ],
        );
      },);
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
                   SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  Image.asset("assets/Images/logo_talking.png",height: MediaQuery.of(context).size.height * 0.25,width: MediaQuery.of(context).size.width * 0.25,),
                   SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                   WTextFormFieldStyle(
                     controller: userNameController,
                     hintText: "Enter Username", labelText: "Enter Username",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                   WTextFormFieldStyle(
                     controller: emailController,
                     hintText: "Enter Email", labelText: "Enter Email",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                   WTextFormFieldStyle(
                     hideshowButton: true,
                     obscureText: true,
                     controller: createPasswordController,
                     hintText: "Create Password", labelText: "Create password",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                   WTextFormFieldStyle(
                     hideshowButton: true,
                     obscureText: true,
                     controller: confirmPasswordController,
                     hintText: "Confirm Password", labelText: "Confirm Password",),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  WCustomButton(text: "Sign Up", onPress: () {
                    _singUp();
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
                      Text("Already have an account", style: TextStyle(color: Colors.white70,fontSize: MediaQuery.of(context).size.height / 22)),
                      GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, "/wSignInScreen");
                          },
                          child: Text("Sing In ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height / 23),)),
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
