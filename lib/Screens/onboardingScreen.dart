import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class onboardingScreen extends StatefulWidget {
  const onboardingScreen({super.key});

  @override
  State<onboardingScreen> createState() => _onboardingScreenState();
}

class _onboardingScreenState extends State<onboardingScreen> {

  final PageController controller_onboard = PageController();
  bool onLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller_onboard,
            onPageChanged: (index) {
              onLastPage = (index == 2);
            },
            children: [
              page(couleur1: Color(0xFF0F172A), image: "assets/american football.jpg", title: "Find your squad", Description: "Connect with local players and never play a short-handed game again"),
              page(couleur1: Color(0xFF0F172A), image: "assets/Basketall.jpg", title: "Book in seconds", Description: "Instant access to the best courts in the city. No phone calls required."),
              page(couleur1: Color(0xFF0F172A), image: "assets/Padel court.jpg", title: "Let's get playing", Description: "Your next match is just a few taps away. Welcome to Arena."),
            ],
          ),
          Container(
            alignment: Alignment(0, 0.89),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 3,),
                GestureDetector(
                  child: Text("skip"),
                  onTap:() {
                    controller_onboard.jumpToPage(2);
                  },
                ),
                SmoothPageIndicator(
                  controller: controller_onboard,
                  count: 3,
                  effect: WormEffect(
                    activeDotColor: const Color(0xFF0F172A),
                    dotColor: Color(0xFF5073C7),
                    dotHeight: 7,
                    dotWidth: 24,
                    paintStyle: PaintingStyle.fill
                  ),
                ),
                onLastPage? Text("Done")
                : 
                GestureDetector(
                  child: Text("next"),
                  onTap:() {
                    controller_onboard.nextPage(duration: Duration(milliseconds: 500), curve: Curves.easeIn);
                  },
                ),
                SizedBox(width: 3,)
              ],
            )
          )
        ],
      ),
    );
  }
}

class page extends StatelessWidget {
  const page({super.key, required this.couleur1, required this.image, required this.title, required this.Description});

  final Color couleur1;
  final String image;
  final String title;
  final String Description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: couleur1,
      body: Container(
        child: Column(
          children: [
            Container(
              height: 250,
              width: 310,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(image,), fit: BoxFit.cover)
              ),
            ),
            SizedBox(height: 20,),
            Text(title),
            SizedBox(height: 20,),
            Text(Description)
          ],
        ),
      )
    );
  }
}