import 'package:flutter/material.dart';
import '../screens/login_page.dart';
import '../screens/registration_page.dart';

class AuthContainer extends StatefulWidget {
  const AuthContainer({super.key});

  @override
  State<AuthContainer> createState() => _AuthContainerState();
}

class _AuthContainerState extends State<AuthContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fadeAnimation;

  bool showLogin = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );
  }

  void toggle() {
    if (showLogin) {
      controller.forward();
    } else {
      controller.reverse();
    }

    setState(() {
      showLogin = !showLogin;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FadeTransition(
          opacity: ReverseAnimation(fadeAnimation),
          child: LoginPage(onSwitch: toggle),
        ),
        FadeTransition(
          opacity: fadeAnimation,
          child: RegistrationPage(onSwitch: toggle),
        ),
      ],
    );
  }
}