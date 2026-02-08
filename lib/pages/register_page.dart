import 'package:chat_app/helper/show_snackBar_method.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/widgets/constants.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});
  static String id = "RegisterPage";

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? email;

  bool isLoading = false;

  String? password;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(39, 69, 97, 1),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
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
                      "Register",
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
                          await registerMethod();

                          Navigator.pushNamed(
                            context,
                            ChatPage.id,
                            arguments: email,
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'email-already-in-use') {
                            showSnackBarMethod(context, "email already exists");
                          } else if (e.code == 'weak-password') {
                            showSnackBarMethod(context, "weak password");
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
                    buttonText: "REGISTER",
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "already have an account ",
                        style: TextStyle(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "   Log In",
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

  Future<void> registerMethod() async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
