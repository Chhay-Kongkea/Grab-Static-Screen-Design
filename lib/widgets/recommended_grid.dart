import 'package:flutter/material.dart';

class RecommendedGrid extends StatelessWidget {
  const RecommendedGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 13,
        mainAxisSpacing: 18,
        childAspectRatio: .78,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          _RecommendationCard(image: 'assets/images/seafood_ad.jpg', isAd: true),
          _RecommendationCard(image: 'assets/images/drink_ad.jpg'),
          _RecommendationCard(image: 'assets/images/drink_ad.jpg'),
          _RecommendationCard(image: 'assets/images/seafood_ad.jpg'),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.image, this.isAd = false});
  final String image;
  final bool isAd;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(21),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(image, fit: BoxFit.cover),
          if (isAd)
            Positioned(
              top: 11,
              left: 11,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFF555555), borderRadius: BorderRadius.circular(14)),
                child: const Text('Ad', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
              ),
            ),
        ],
      ),
    );
  }
}
