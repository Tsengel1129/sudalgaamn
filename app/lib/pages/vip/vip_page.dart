import 'package:flutter/material.dart';
import 'package:app/models/ad_item.dart';
import 'package:app/widgets/chip_pill.dart';
import 'package:app/widgets/ad_card.dart';
import 'package:app/pages/vip/vip_finance_ad_page.dart';

class VipPage extends StatefulWidget {
  const VipPage({super.key});

  @override
  State<VipPage> createState() => _VipPageState();
}

class _VipPageState extends State<VipPage> {
  bool _vipFinanceViewed = false;

  static const List<AdItem> vipAds = [
    AdItem(title: 'VIP Finance Ad', subtitle: 'High reward • video', reward: 25, viewed: false, icon: Icons.savings),
    AdItem(title: 'VIP Telecom', subtitle: 'High reward • quiz', reward: 20, viewed: false, icon: Icons.wifi_tethering),
    AdItem(title: 'VIP Travel', subtitle: 'High reward • read+quiz', reward: 30, viewed: true, icon: Icons.flight),
    AdItem(title: 'VIP Shopping', subtitle: 'High reward • banner', reward: 18, viewed: false, icon: Icons.local_mall),
  ];

  List<AdItem> get _displayedAds {
    return vipAds.asMap().entries.map((e) {
      final isFinanceAd = e.value.title == 'VIP Finance Ad';
      if (isFinanceAd && _vipFinanceViewed) {
        return AdItem(
          title: e.value.title,
          subtitle: e.value.subtitle,
          reward: e.value.reward,
          viewed: true,
          icon: e.value.icon,
        );
      }
      return e.value;
    }).toList();
  }

  void _onVipFinanceCompleted() {
    setState(() => _vipFinanceViewed = true);
  }

  void _openVipFinanceAd(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => VipFinanceAdPage(
          onCompleted: _onVipFinanceCompleted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final displayed = _displayedAds;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              children: [
                Text(
                  'VIP',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.grey.shade800,
                      ),
                ),
                const Spacer(),
                ChipPill(icon: Icons.star, text: 'High reward', color: cs.primary),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: const Color(0xFFFFC107).withOpacity(0.12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock_open, color: const Color(0xFFFFC107)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'VIP дээр оноо өндөр. Зар үзээд/уншаад богино тест бөглөвөл оноо авна.',
                        style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final item = displayed[i];
                final isFinanceAd = item.title == 'VIP Finance Ad';
                if (isFinanceAd) {
                  return InkWell(
                    onTap: () => _openVipFinanceAd(context),
                    borderRadius: BorderRadius.circular(18),
                    child: AdCard(item: item),
                  );
                }
                return AdCard(item: item);
              },
              childCount: displayed.length,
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
