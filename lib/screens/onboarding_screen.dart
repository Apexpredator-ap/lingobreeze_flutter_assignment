import 'package:flutter/material.dart';
import '../widgets/bottom_curve.dart';
import '../model/onboarding_model.dart';
import 'language_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<OnboardingContent> _contents = [
    OnboardingContent(
      headline: "AHOY!",
      subHeadline: "Welcome aboard!",
      description: "Learn Language as you sail through islands of adventure!",
      imagePath: "assets/images/hoppie.png",
      bottomColor: const Color(0xFF96D75C),
    ),
    OnboardingContent(
      headline: "FOCUS!",
      subHeadline: "Your Mind!",
      description: "Master words, unlock treasures and level up your journey.",
      imagePath: "assets/images/moksh.png",
      bottomColor: const Color(0xFF8B5A35),
    ),
    OnboardingContent(
      headline: "PREPARE!",
      subHeadline: "For the Quest!",
      description:
      "Face tougher challenges, earn rare rewards & rise as a true language warrior.",
      imagePath: "assets/images/moksh2.png",
      bottomColor: Colors.white,
    ),
    OnboardingContent(
      headline: "JOURNEY!",
      subHeadline: "Awaits!",
      description: "",
      imagePath: "assets/images/hoppie.png",
      bottomColor: Colors.transparent,
    ),
  ];

  // 👇 background color per page
  Color _backgroundColor(int index) {
    switch (index) {
      case 0:
        return const Color(0xFF0E2A47);
      case 1:
        return const Color(0xFF3B2415);
      case 2:
      case 3:
        return const Color(0xFF051B33);
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemCount: _contents.length,
            itemBuilder: (context, index) {
              return _buildPage(
                _contents[index],
                index == 3,
                _backgroundColor(index),
              );
            },
          ),

          if (_currentIndex != 3)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 200,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    CustomPaint(
                      size: const Size(double.infinity, 150),
                      painter: BottomCurvePainter(
                        color: const Color(0xFF96D75C),
                      ),
                    ),
                    Positioned(
                      bottom: 40,
                      child: _buildArrowButton(),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPage(
      OnboardingContent content, bool isLastPage, Color bgColor) {
    String characterName = "";
    if (content.imagePath.contains("hoppie")) {
      characterName = "HOPPIE";
    } else if (content.imagePath.contains("moksh")) {
      characterName = "MOKSH";
    }

    // Special layout for the last page (Journey Awaits)
    if (isLastPage) {
      return Container(
        color: bgColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Text(
                content.headline,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                content.subHeadline,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),

              // Character in circular container
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1929),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(
                    content.imagePath,
                    height: 240,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const Spacer(),

              // LingoBreeze branding
              const Text(
                "LingoBreeze",
                style: TextStyle(
                  fontSize: 32,
                  color: Color(0xFF4DD0E1),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 60),

              // Start button
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push(_slideFromRight(const LanguageScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "Lets Get Started",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      );
    }

    // Regular pages layout
    return Container(
      color: bgColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Text(
              content.headline,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content.subHeadline,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              content.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                height: 1.5,
              ),
            ),
            const Spacer(),
            Image.asset(content.imagePath, height: 250),

            if (characterName.isNotEmpty) ...[
              const SizedBox(height: 30),
              Text(
                characterName,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              ),
            ],

            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  Widget _buildArrowButton() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: _contents[_currentIndex].bottomColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
      ),
      child: InkWell(
        onTap: () {
          _controller.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        child: const Icon(Icons.arrow_forward, color: Colors.white, size: 32),
      ),
    );
  }

  Route _slideFromRight(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }
}