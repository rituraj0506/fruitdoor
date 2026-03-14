import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruitdoor/features/avaliablitycheck/presentation/service_available_screen.dart';

import 'features/avaliablitycheck/data/location_repository_impl.dart';
import 'features/avaliablitycheck/domain/usecases/get_current_location.dart';
import 'features/avaliablitycheck/presentation/cubits/location_cubit.dart';

class UltraPremiumSplash extends StatefulWidget {
  const UltraPremiumSplash({super.key});

  @override
  State<UltraPremiumSplash> createState() => _UltraPremiumSplashState();
}

class _UltraPremiumSplashState extends State<UltraPremiumSplash>
    with TickerProviderStateMixin {
  late AnimationController iconController;
  late Animation<double> scaleAnim;
  late Animation<double> floatAnim;

  @override
  void initState() {
    super.initState();

    /// Icon Animation
    iconController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);

    scaleAnim = Tween(begin: 0.9, end: 1.05).animate(
      CurvedAnimation(parent: iconController, curve: Curves.easeInOut),
    );

    floatAnim = Tween(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: iconController, curve: Curves.easeInOut),
    );

    /// Navigate after splash
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => LocationCubit(
              GetCurrentLocation(
                LocationRepositoryImpl(
                ),
              ),
            ),
            child: const ServiceAvailableScreen(),
          ),
        ),
      );
    });

  }

  @override
  void dispose() {
    iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// 🌈 Animated Gradient Background
          AnimatedContainer(
            duration: const Duration(seconds: 3),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFF6FBEF),
                  Color(0xFFDFF1D8),
                  Color(0xFFC8E6C9),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// 🍃 Floating Particles
          ...List.generate(15, (index) => const FloatingParticle()),

          /// 🧊 Glass Fruit Badge + Text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// 🍎 Animated Glass Icon
                AnimatedBuilder(
                  animation: iconController,
                  builder: (_, child) {
                    return Transform.translate(
                      offset: Offset(0, floatAnim.value),
                      child: Transform.scale(
                        scale: scaleAnim.value,
                        child: Container(
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withOpacity(0.4),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.2),
                                blurRadius: 40,
                                spreadRadius: 5,
                              )
                            ],
                          ),
                          child: const Text(
                            "🍎",
                            style: TextStyle(fontSize: 90),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 40),

                /// ✨ Premium Text
                const Text(
                  "Fresh Fruits.\nFixed Schedule.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B5E20),
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Monthly Subscription",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🍃 Floating Particle Widget
////////////////////////////////////////////////////////////

class FloatingParticle extends StatefulWidget {
  const FloatingParticle({super.key});

  @override
  State<FloatingParticle> createState() => _FloatingParticleState();
}

class _FloatingParticleState extends State<FloatingParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  final random = Random();

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2 + random.nextInt(2)),
    )..repeat();

    animation = Tween<double>(begin: 0, end: 1).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, child) {
        return Positioned(
          left: random.nextDouble() * MediaQuery.of(context).size.width,
          bottom: animation.value * MediaQuery.of(context).size.height,
          child: Opacity(
            opacity: 0.3,
            child: const Text(
              "🍃",
              style: TextStyle(fontSize: 20),
            ),
          ),
        );
      },
    );
  }
}
