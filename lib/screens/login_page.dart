import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import '../auth/auth_container.dart';

class LoginPage extends StatefulWidget {
   final VoidCallback onSwitch;

  const LoginPage({super.key, required this.onSwitch});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, _) {
                return CustomPaint(
                  painter: BubblePainter(controller.value),
                );
              },
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 420),
                      padding: const EdgeInsets.all(30),

                      // 🤍 soft premium glass (no border)
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white.withValues(alpha: 0.22),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.10),
                            blurRadius: 35,
                            offset: const Offset(0, 18),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "assets/images/logo.png",
                            height: 150,
                            width: 150,
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Track your finances effortlessly",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 35),

                          TextField(
                            decoration: InputDecoration(
                              hintText: "Email",
                              prefixIcon: const Icon(Icons.email_outlined),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          TextField(
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: "Password",
                              prefixIcon: const Icon(Icons.lock_outline),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text("Forgot Password?"),
                            ),
                          ),

                          const SizedBox(height: 10),

                          SizedBox(
                            width: double.infinity,
                            height: 58,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                elevation: 10,
                                backgroundColor: const Color.fromARGB(255, 24, 19, 113),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Row(
                          //   children: [
                          //     Expanded(
                          //       child: Divider(
                          //         color: Colors.grey.shade300,
                          //       ),
                          //     ),
                          //     const Padding(
                          //       padding: EdgeInsets.symmetric(horizontal: 12),
                          //       child: Text("OR"),
                          //     ),
                          //     Expanded(
                          //       child: Divider(
                          //         color: Colors.grey.shade300,
                          //       ),
                          //     ),
                          //   ],
                          // ),

                          // const SizedBox(height: 25),

                          // OutlinedButton.icon(
                          //   onPressed: () {},
                          //   icon: const Icon(Icons.account_circle_outlined),
                          //   label: const Text("Continue with Google"),
                          //   style: OutlinedButton.styleFrom(
                          //     minimumSize: const Size.fromHeight(55),
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(18),
                          //     ),
                          //   ),
                          // ),

                          // const SizedBox(height: 25),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account?"),
                              TextButton(
                                onPressed: widget.onSwitch,
                                child: const Text("Create Account"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BubblePainter extends CustomPainter {
  final double progress;

  BubblePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    final bubbles = [
      const Color(0xFF0B132B),
      const Color(0xFF1C2541),
      const Color(0xFF3A506B),
      const Color(0xFF5BC0BE),
      const Color(0xFFD4AF37),
    ];

    for (int i = 0; i < 12; i++) {
      paint.color = bubbles[i % bubbles.length].withValues(alpha: 0.08);

      final x = size.width *
          ((i * 0.13 + progress * (0.3 + i * .02)) % 1);

      final y = size.height *
          ((i * 0.17 + progress * (0.2 + i * .01)) % 1);

      final radius = 60 + (i * 10);

      canvas.drawCircle(
        Offset(x, y),
        radius.toDouble(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant BubblePainter oldDelegate) => true;
}