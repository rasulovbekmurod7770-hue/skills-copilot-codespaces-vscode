import 'package:flutter/material.dart';
import 'package:lesson_tasks/features/social_media_app_ui/home/presentation/widgets/primary_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final PageController _pageController = PageController();
  final bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: .infinity,
        height: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
                    colors: [Color(0xFFF2CBD0), Color(0xFFF4CED9)],
                    begin: .topCenter,
                    end: .bottomCenter,
                  ), 
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              width: .infinity,
              height: 246,
              decoration: BoxDecoration(
                color: Color(0xFFC4C4C4),
                borderRadius: .only(bottomRight: Radius.circular(60)),
              ),
              child: Column(
                crossAxisAlignment: .start,
        
                children: [
                  const SizedBox(height: 60),
                  Padding(
                    padding: const .symmetric(horizontal: 40),
                    child: Text(
                      "The best photos \nfrom good people",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: .w400,
                        color: Color(0xFF6A515E),
                      ),
                    ),
                  ),
        
                  const SizedBox(height: 32),
                  Padding(
                    padding: const .symmetric(horizontal: 40),
                    child: Row(
                      spacing: 11.81,
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xffa0678429),
                          radius: 3.32,
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xFFA06784),
                          radius: 3.32,
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xffa0678429),
                          radius: 3.32,
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xffa0678429),
                          radius: 3.32,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: .infinity,
                decoration: BoxDecoration(
                  color: Colors.transparent
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Image(image: AssetImage("assets/images/image 3.png")),
                    const SizedBox(height: 33),
                    InkWell(
                      onTap: () {},
                      child: Image(
                        image: AssetImage("assets/images/Group 6.png"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
