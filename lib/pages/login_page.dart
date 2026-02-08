import 'package:chat_app/helper/show_snackBar_method.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:chat_app/widgets/constants.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});
  static String id = "LoginPage";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email;
  bool isLoading = false;
  String? password;
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            //عشان ميديش اوفر فلو لما اكتب في ال text field بسبب لوحة المفاتيح
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  SizedBox(height: 80),
                  Image.asset(kLogo),
                  Text(
                    "Scholar Chat",
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontFamily: kFontFamilyPacifico,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Sign In",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 4),
                  CustomFormTextfield(
                    onChanged: (value) {
                      email = value;
                    },
                    hintText: "Email",
                  ),
                  const SizedBox(height: 6),
                  CustomFormTextfield(
                    obscureText: true,
                    onChanged: (value) {
                      password = value;
                    },
                    hintText: "password",
                  ),
                  const SizedBox(height: 18),
                  CustomButton(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await signInMethod();

                          Navigator.pushNamed(
                            context,
                            ChatPage.id,
                            arguments: email,
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            showSnackBarMethod(
                              context,
                              'No account found for this email.',
                            );
                          } else if (e.code == 'wrong-password') {
                            showSnackBarMethod(
                              context,
                              'Wrong password provided.',
                            );
                          } else if (e.code == 'invalid-credential') {
                            showSnackBarMethod(
                              context,
                              'Invalid email or password.',
                            );
                          } else {
                            showSnackBarMethod(context, e.code);
                          }
                        } catch (e) {
                          showSnackBarMethod(context, e.toString());
                        }
                      }
                      isLoading = false;
                      setState(() {});
                    },
                    buttonText: "Sign In",
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "don't have an account ?",
                        style: TextStyle(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RegisterPage.id);
                        },
                        child: Text(
                          "   Register",
                          style: TextStyle(color: Color(0xffC7EDE6)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signInMethod() async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
