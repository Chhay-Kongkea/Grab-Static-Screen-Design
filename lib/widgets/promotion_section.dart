import 'package:flutter/material.dart';
import 'horizontal_drag_scroll_behavior.dart';

class PromotionSection extends StatelessWidget {
  const PromotionSection({super.key});

  static const _promotions = [
    _Promotion(
      image: 'assets/images/promo_locker.jpg',
      caption: 'Get a free GrabFood Locker at your building',
      width: 488,
    ),
    _Promotion(
      image: 'assets/images/promo_locker.jpg',
      caption: 'Discover more offers with GrabFood',
      width: 310,
    ),
    _Promotion(
      image: 'assets/images/promo_locker.jpg',
      caption: 'Enjoy convenient delivery every day',
      width: 310,
    ),
    _Promotion(
      image: 'assets/images/promo_locker.jpg',
      caption: 'Explore more deals and promotions',
      width: 310,
    ),
    _Promotion(
      image: 'assets/images/promo_locker.jpg',
      caption: 'Order your favorite meals today',
      width: 310,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 21),
          child: Row(
            children: [
              Text(
                'Request Now',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
              ),
              SizedBox(width: 9),
              Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF9E9E9E),
                size: 29,
              ),
              Spacer(),
              Text(
                'Order',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 287,
          child: ScrollConfiguration(
            behavior: const HorizontalDragScrollBehavior(),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(left: 20, right: 12),
              itemCount: _promotions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final promotion = _promotions[index];

                return _PromotionCard(
                  image: promotion.image,
                  caption: promotion.caption,
                  width: promotion.width,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _Promotion {
  const _Promotion({
    required this.image,
    required this.caption,
    required this.width,
  });

  final String image;
  final String caption;
  final double width;
}

class _PromotionCard extends StatelessWidget {
  const _PromotionCard({
    required this.image,
    required this.caption,
    required this.width,
  });

  final String image;
  final String caption;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: Image.asset(
              image,
              width: width,
              height: 244,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
