import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profile_edit/screens/LoginScreen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/contact_us_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Profile Edit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const ProfileScreen()),
        GetPage(name: '/edit-profile', page: () => const EditProfileScreen()),
        GetPage(name: '/change-password', page: () => const ChangePasswordScreen()),
        GetPage(name: '/contact-us', page: () => const ContactUsScreen()),
        GetPage(name: '/login', page: () =>  const LoginScreen()),
      ],
    );
  }
}