import 'package:flutter/material.dart';
import 'package:test_proyecto_bootcamp/views/widgets/custom_text_field.dart';
import '../../core/app_colores.dart';
class ForgotPasswordView extends StatefulWidget {

  const ForgotPasswordView({super.key});
  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordView();
}

class _ForgotPasswordView extends State<ForgotPasswordView> {
  final _forgotKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      SafeArea(
          child:
          SingleChildScrollView(
            child: Padding(
              padding : EdgeInsets.all(10.0),
              child:
              Column(
                children: [
                  const SizedBox(height: 20),
                  Image.asset("assets/onboarding/logo.png"),
                  Row(
                    children: [
                      const Spacer(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Skip",
                            style: TextStyle(
                              color: Color(0xFFFF6B35),
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                  const SizedBox(height: 120),
                  Text("Forgot password",
                      style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'DM Sans',
                      color: AppColores.textBlack
                  )
                  ),
                  const SizedBox(height: 20),
                  Text('Enter your email address to request a \n password reset.',
                    style: TextStyle(
                        fontSize: 14,
                        height: 1.3,
                        color: Colors.black54
                    ),
                  ),
                  const SizedBox(height: 74),
                  Form(
                    key: _forgotKey,
                    child:
                    CustomTextField(label: 'Email Address', hintText: 'Enter email', controller: emailCtrl),
                  ),
                  const SizedBox(height: 180),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white,
                          blurRadius: 12.0,
                          spreadRadius: 0.0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black87,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
                      ),
                      onPressed: () {
                        //  lógica de inicio de sesión
                      },
                      child: Row(

                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Image.network( 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjeX6ku69_92RMDzmUn_e0swxsNonUDN2JaTZ_XamgOw&s=10', height: 20.0, width: 20.0, ),

                          const SizedBox(width: 12.0),
                          const Text(
                            'Sign-in with Google',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF1F1F1F),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: (){},

                    style:
                    ElevatedButton.styleFrom(
                        backgroundColor: AppColores.primaryOrange,
                        minimumSize:  Size(335,51)
                    ),  child:Text("Create an account",
                    style: TextStyle(
                        color: Colors.white
                    ),
                  ),


                  ),
                  const SizedBox(width: 90,height: 30),

                  Text("Login to my account",style: TextStyle(color: Colors.deepOrange),)


                ],
              ),

            ),
          )
      ),
    );
  }
}