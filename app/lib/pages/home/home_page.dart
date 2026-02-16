import 'dart:async';
import 'package:flutter/material.dart';
import 'package:app/models/ad_item.dart';
import 'package:app/widgets/top_bar.dart';
import 'package:app/widgets/chip_pill.dart';
import 'package:app/widgets/banner_card.dart';
import 'package:app/widgets/ad_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _bannerController = PageController(viewportFraction: 0.92);
  Timer? _timer;
  int _bannerIndex = 0;

  final List<AdItem> _ads = const [
    AdItem(title: 'Coffee Promo', subtitle: '15 sec video ad', reward: 10, viewed: false, icon: Icons.local_cafe),
    AdItem(title: 'Bank Survey', subtitle: 'Read short text', reward: 8, viewed: true, icon: Icons.account_balance),
    AdItem(title: 'E-commerce', subtitle: 'Watch banner + quiz', reward: 12, viewed: false, icon: Icons.shopping_bag),
    AdItem(title: 'Food Delivery', subtitle: 'Read tips + quiz', reward: 7, viewed: true, icon: Icons.delivery_dining),
    AdItem(title: 'Mobile Operator', subtitle: '10 sec ad', reward: 9, viewed: false, icon: Icons.network_cell),
    AdItem(title: 'Insurance', subtitle: 'Read short info', reward: 6, viewed: false, icon: Icons.verified_user),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_bannerController.hasClients) return;
      _bannerIndex = (_bannerIndex + 1) % 3;
      _bannerController.animateToPage(
        _bannerIndex,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: TopBar(
              title: 'Sudalgaamn',
              trailing: ChipPill(icon: Icons.bolt, text: 'Onoo: 120', color: cs.primary),
            ),
          ),
        ),

        /// Banner carousel
        SliverToBoxAdapter(
          child: SizedBox(
            height: 150,
            child: PageView.builder(
              controller: _bannerController,
              itemCount: 3,
              onPageChanged: (i) => setState(() => _bannerIndex = i),
              itemBuilder: (context, i) => BannerCard(index: i),
            ),
          ),
        ),

        /// Dots
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (i) {
                final active = i == _bannerIndex;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: active ? 18 : 8,
                  decoration: BoxDecoration(
                    color: active ? const Color(0xFFFFC107) : Colors.amber.shade200,
                    borderRadius: BorderRadius.circular(99),
                  ),
                );
              }),
            ),
          ),
        ),

        /// Section title
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            child: Row(
              children: [
                Text(
                  'Үзэх зарууд',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade800,
                      ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list),
                  label: const Text('Filter'),
                ),
              ],
            ),
          ),
        ),

        /// Grid ads
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, i) => AdCard(item: _ads[i]),
              childCount: _ads.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.92,
            ),
          ),
        ),
      ],
    );
  }
}
