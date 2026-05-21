import 'package:flutter/material.dart';

import '../core/widgets/app_button.dart';
import '../core/widgets/app_card.dart';
import '../core/widgets/app_text_field.dart';
import '../core/widgets/status_badge.dart';

class UIKitDemoScreen extends StatelessWidget {

  UIKitDemoScreen({super.key});

  final TextEditingController controller =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("UI Kit Demo"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: ListView(

          children: [

            const Text(
              "Buttons",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            AppButton(
              label: "Primary Button",
              onPressed: () {},
            ),

            const SizedBox(height: 10),

            AppButton(
              label: "Secondary Button",
              variant: ButtonVariant.secondary,
              onPressed: () {},
            ),

            const SizedBox(height: 10),

            AppButton(
              label: "Outlined Button",
              variant: ButtonVariant.outlined,
              onPressed: () {},
            ),

            const SizedBox(height: 30),

            const Text(
              "TextField",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            AppTextField(
              label: "Email",
              controller: controller,
              prefixIcon: Icons.email,
            ),

            const SizedBox(height: 30),

            const Text(
              "Status Badge",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Wrap(
              spacing: 10,
              runSpacing: 10,

              children: [

                StatusBadge(status: "PUBLISHED"),
                StatusBadge(status: "RENTED"),
                StatusBadge(status: "DRAFT"),
                StatusBadge(status: "ARCHIVED"),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Card",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const AppCard(

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    "Appartement Moderne",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Yaoundé - Bastos",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}