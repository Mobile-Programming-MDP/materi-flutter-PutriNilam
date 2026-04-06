import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:cepu_app/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

future<void> signOut() async{
  await FirebaseAuth.instance.signOut();
  if (!mounted) return;
  Navigator.pushAndRemoveUntil(
    MaterialPageRoute(builder: (context) => SignInScreen()),
    (Route) => false,
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: const Center(child: Text("You Have Been Signed In!")),
    );
  }
}
