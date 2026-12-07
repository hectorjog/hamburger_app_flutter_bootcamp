import 'package:flutter/material.dart';
import 'package:test_proyecto_bootcamp/views/widgets/custom_text_field.dart';
import '../../core/app_colores.dart';

class LoginView extends StatefulWidget {

const LoginView({super.key});

@override
State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _loginKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passCtrl = TextEditingController();
@override
Widget build(BuildContext context) {
return Scaffold(
    body: SafeArea(
      child: Padding(
          padding: EdgeInsets.all(24.0),
      child: Column(

        children: [
          Image.asset('./assets/onboarding/logo.png'),

          Row(
            mainAxisAlignment: .end,

            children: [


              TextButton(
                onPressed: () {},
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: Color(0xFFFF6B35),
                  ),
                ),
              ),


            ],
          ),

  const SizedBox(height: 20),
  const Text(
    'Login to your account',
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      fontFamily: 'DM Sans',
      color: AppColores.textBlack,
    ),
  ),
  const SizedBox(height: 18),
  const Text(
    'Good to see you again, enter your details \nbelow to continue ordering.',
    style: TextStyle(
      fontSize: 13,
      color: Colors.black54,
      height: 1.3,
    ),
  ),
  const SizedBox(height: 94),
          Form(
            key: _loginKey,
            child:
            Column(
              children: [
                CustomTextField(label: 'Email Address', hintText: 'Enter email', controller: emailCtrl),
                const SizedBox(height: 8),
                CustomTextField(label: 'Password', hintText: 'Enter password', controller: passCtrl),
                const SizedBox(height: 98),
              ],
            ),
          ),

          const SizedBox(height: 80),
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
              onPressed: (){}, style:
          ElevatedButton.styleFrom(
              backgroundColor: AppColores.primaryOrange,
              minimumSize:  Size(335,51)
          ),
              child:Text("Create an account",
                style: TextStyle(
                    color: Colors.white
                ),
              ),



          ),
          const SizedBox(width: 90,height: 30),
          Center(
            child:
            TextButton(
                onPressed: (){},
                child:
                Text("Login to my account",
                  style: TextStyle(
                      color: Colors.deepOrange,
                    fontSize: 15,
                    fontWeight: FontWeight.w700
                  ),
                )
            ),
          ),




        ],


      ),
      ),

    
  ),

);

}

}

