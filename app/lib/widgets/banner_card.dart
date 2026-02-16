import 'package:flutter/material.dart';

class BannerCard extends StatelessWidget {
  final int index;
  const BannerCard({required this.index});

  static const Color primaryYellow = Color(0xFFFFC107);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> data = [
      {
        "title": "🔥 2x Onoo Campaign",
        "desc": "Өнөөдөр VIP зар үзвэл оноо 2 дахин.",
        "icon": Icons.local_fire_department,
      },
      {
        "title": "🎁 Daily Bonus",
        "desc": "Өдөр бүр 3 зар үзээд бонус ав.",
        "icon": Icons.card_giftcard,
      },
      {
        "title": "📚 Text + Mini Quiz",
        "desc": "30 секунд уншаад тест өг.",
        "icon": Icons.menu_book,
      },
    ];

    final item = data[index];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [
                Color(0xFFFFF8E1),
                Color(0xFFFFFDE7),
                Colors.white,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  color: primaryYellow.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(item["icon"] as IconData, color: primaryYellow),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item["title"] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: Colors.grey.shade800,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item["desc"] as String,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: () {},
                child: const Text('Үзэх'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
