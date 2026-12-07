import 'package:flutter/material.dart';
import 'core/app_routes.dart';
import 'core/app_colores.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Hambuerger',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primaryColor: AppColores.primaryOrange,
            scaffoldBackgroundColor: Colors.white,
            useMaterial3: true,
          ),
          initialRoute: AppRoutes.onboarding,
          routes: AppRoutes.routes,
        );
      },
    );
    /*
    return MaterialApp(
      title: 'Flutter Hambuerger',
      initialRoute: AppRoutes.onboarding,
      routes: AppRoutes.routes,
    );*/
  }
}





