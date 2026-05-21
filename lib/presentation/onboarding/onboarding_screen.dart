import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final PageController controller = PageController();

  int currentPage = 0;

  final List<Map<String, String>> pages = [

    {
      "title": "Trouvez votre nid idéal",
      "description": "Recherchez facilement votre logement.",
    },

    {
      "title": "Publiez facilement",
      "description": "Les propriétaires peuvent publier rapidement.",
    },

    {
      "title": "Prix intelligents",
      "description": "Des prix suggérés par IA.",
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Column(

        children: [

          Expanded(

            child: PageView.builder(

              controller: controller,

              itemCount: pages.length,

              onPageChanged: (index) {

                setState(() {
                  currentPage = index;
                });
              },

              itemBuilder: (context, index) {

                return Padding(

                  padding: const EdgeInsets.all(24),

                  child: Column(

                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Container(
                        height: 220,
                        width: 220,

                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      const SizedBox(height: 40),

                      Text(
                        pages[index]["title"]!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        pages[index]["description"]!,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: List.generate(

              pages.length,

              (index) => AnimatedContainer(

                duration: const Duration(milliseconds: 300),

                margin: const EdgeInsets.all(4),

                height: 10,

                width: currentPage == index ? 24 : 10,

                decoration: BoxDecoration(
                  color: currentPage == index
                      ? AppColors.primary
                      : Colors.grey,

                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.all(24),

            child: SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {

                  if(currentPage == 2) {
                    context.go('/home');
                  } else {

                    controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  }
                },

                child: Text(
                  currentPage == 2
                      ? "Commencer"
                      : "Suivant",
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}