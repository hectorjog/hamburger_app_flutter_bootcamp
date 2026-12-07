
import 'package:flutter/material.dart';

class OnBoarding2 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
            child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/onboarding/logo.png"),
                      // Botón "Skip" alineado a la derecha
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
                  Column(
                    mainAxisAlignment: .center,
                    children: [
                      Text("Choose from a wide range of \ndelicious meals",style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),),
                      Image.asset("assets/onboarding/onboarding_2.png")
                    ],
                  ),
                ]
            )
        )
    );
  }
  }


