import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgDeep,
        title: const Text('About Gearora', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.orange, Color(0xFFEA580C)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(Icons.sports_soccer, color: Colors.white, size: 44),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Gearora',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 30, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 6),
            const Center(
              child: Text(
                'Check Before you Go!',
                style: TextStyle(color: AppColors.orangeSoft, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 24),
            _infoCard(
              title: 'About Us',
              text:
                  'Gearora is a sports equipment stock checking app that helps you find the right gear before you visit the store. '
                  'Browse equipment by category, check availability, compare prices, and reserve items easily.',
            ),
            const SizedBox(height: 12),
            _infoCard(
              title: 'What You Can Do',
              text:
                  '• Search sports equipment by name\n'
                  '• Check stock status (In Stock / Low Stock / Out of Stock)\n'
                  '• View price and available quantity\n'
                  '• Add items to cart and reserve equipment\n'
                  '• Manage inventory through admin tools',
            ),
            const SizedBox(height: 12),
            _infoCard(
              title: 'Our Mission',
              text:
                  'To make sports shopping simple and reliable by showing real-time stock information so you never waste a trip.',
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('App Version', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  SizedBox(height: 4),
                  Text('1.0.0', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoCard({required String title, required String text}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}
