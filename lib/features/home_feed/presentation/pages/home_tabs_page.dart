import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../donations/presentation/cubit/donations_cubit.dart';
import '../../../donations/presentation/pages/donations_tab.dart';
import 'home_feed_page.dart';

/// Home with two tabs: blood requests (the existing feed) and donations.
class HomeTabsPage extends StatefulWidget {
  const HomeTabsPage({super.key, this.initialTab = 0});
  final int initialTab;
  @override
  State<HomeTabsPage> createState() => _HomeTabsPageState();
}

class _HomeTabsPageState extends State<HomeTabsPage> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 512),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SegmentedButton<int>(
                key: const Key('home-tabs'),
                showSelectedIcon: false,
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: AppColors.ink,
                  selectedForegroundColor: Colors.white,
                ),
                segments: [
                  ButtonSegment(value: 0, label: Text(t.bloodRequestsTab)),
                  ButtonSegment(value: 1, label: Text(t.donationsTab)),
                ],
                selected: {_tab},
                onSelectionChanged: (s) => setState(() => _tab = s.first),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: IndexedStack(
                index: _tab,
                children: [
                  const HomeFeedPage(),
                  BlocProvider(
                    create: (_) => getIt<DonationsCubit>()..load(),
                    child: const DonationsTab(),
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
