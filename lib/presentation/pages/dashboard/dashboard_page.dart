import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/dimensions.dart';
import '../../../logic/blocs/dashboard_bloc.dart';
import '../../../data/models/dashboard_models.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // ─── placeholder image box helper ─────────────────────────────────────────
  static Widget _imgBox({
    double? width,
    double? height,
    double radius = 12,
    Color color = const Color(0xFF1E1E1E),
    String? label,
    IconData icon = Icons.image_rounded,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white24, size: 28),
          if (label != null) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white38, fontSize: 10),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DashboardBloc()..add(DashboardLoaded()),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is! DashboardReady) {
            return const Scaffold(
              backgroundColor: AppColors.background,
              body: Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            );
          }
          return Scaffold(
            backgroundColor: AppColors.background,
            // ─── Bottom Navigation ─────────────────────────────────────
            bottomNavigationBar: _buildBottomNav(context, state),
            body: SafeArea(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // ── AppBar ─────────────────────────────────────────
                  SliverToBoxAdapter(child: _buildAppBar(context)),

                  // ── Hero ───────────────────────────────────────────
                  SliverToBoxAdapter(child: _buildHero(context)),

                  // ── Category Icons ─────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildCategories(context, state.categories),
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppDimensions.md),
                  ),

                  // ── Horizontal Banner Cards ────────────────────────
                  SliverToBoxAdapter(child: _buildBannerCards(context)),

                  // ── Enter the World of GB ──────────────────────────
                  SliverToBoxAdapter(
                    child: _buildSectionHeader(
                      'Enter the World of GB',
                      isGold: true,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _buildWorldOfGbGrid(context, state.worldOfGbGames),
                  ),

                  // ── Horse Racing Banner ────────────────────────────
                  SliverToBoxAdapter(child: _buildHorseRacingBanner()),

                  // ── Fantasy Sports ─────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildFantasySportsSection(context, state),
                  ),

                  // ── Game Center ────────────────────────────────────
                  SliverToBoxAdapter(child: _buildGameCenter(context)),

                  // ── Promotional Space ──────────────────────────────
                  SliverToBoxAdapter(child: _buildPromotionalSpace()),

                  // ── Pure Luck ──────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildPureLuck(context, state.pureLuckGames),
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppDimensions.xl),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // AppBar
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.md,
        vertical: AppDimensions.sm,
      ),
      child: Row(
        children: [
          // Hamburger
          GestureDetector(
            onTap: () {},
            child: const Icon(
              Icons.menu_rounded,
              color: Colors.white,
              size: AppDimensions.iconLg,
            ),
          ),
          const SizedBox(width: AppDimensions.sm),
          // Avatar + Welcome
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.8),
                  AppColors.primary,
                ],
              ),
            ),
            child: const Icon(Icons.person, color: Colors.black, size: 20),
          ),
          const SizedBox(width: AppDimensions.xs),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Welcome',
                style: TextStyle(color: Colors.grey, fontSize: 11),
              ),
              Text(
                'Username-Name',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Wallet Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: AppColors.primary,
                  size: 16,
                ),
                const SizedBox(width: 4),
                const Text(
                  '₹200',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.black, size: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Hero
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildHero(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.md,
        vertical: AppDimensions.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Welcome to\nGamerz Bank',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'One wallet. Endless wins.',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                SizedBox(height: 4),
                Text(
                  '100% Secure and Trusted Platform...',
                  style: TextStyle(color: Colors.white38, fontSize: 6),
                ),
              ],
            ),
          ),
          // GB circle monogram
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondary,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: const Center(
              child: Text(
                'GB',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Category Icons
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildCategories(BuildContext context, List<GameCategory> categories) {
    final colors = [
      const Color(0xFFE57373),
      const Color(0xFF4FC3F7),
      const Color(0xFFFFD54F),
      const Color(0xFF81C784),
      const Color(0xFFFF8A65),
    ];
    return SizedBox(
      height: 88,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
        itemCount: categories.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                    color: colors[i % colors.length].withValues(alpha: 0.15),
                    border: Border.all(
                      color: colors[i % colors.length].withValues(alpha: 0.4),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      categories[i].icon,
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  categories[i].name,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Horizontal Banner Cards (IPL / FIFA etc.)
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildBannerCards(BuildContext context) {
    final bannerMeta = [
      {'label': 'FIFA', 'color': const Color(0xFF1565C0)},
      {'label': 'Indian Premier League', 'color': const Color(0xFF283593)},
    ];
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
        itemCount: bannerMeta.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.sm),
            child: _imgBox(
              width: 200,
              height: 110,
              color: bannerMeta[i]['color'] as Color,
              label: bannerMeta[i]['label'] as String,
              icon: Icons.sports_soccer_rounded,
              radius: AppDimensions.radiusLg,
            ),
          );
        },
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Section Header
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildSectionHeader(
    String title, {
    String? subtitle,
    bool isGold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.md,
        AppDimensions.lg,
        AppDimensions.md,
        AppDimensions.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isGold ? AppColors.primary : Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // World of GB — 2-column grid with rect cards
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildWorldOfGbGrid(BuildContext context, List<GameItem> games) {
    final gridItems = [
      {'label': 'Rummy', 'color': const Color(0xFF6A1B9A), 'full': true},
      {
        'label': 'Cricket Games',
        'color': const Color(0xFF1B5E20),
        'full': false,
      },
      {'label': 'Lottery', 'color': const Color(0xFFE65100), 'full': false},
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
      child: Column(
        children: [
          // Full-width Rummy card
          _imgBox(
            width: double.infinity,
            height: 120,
            color: gridItems[0]['color'] as Color,
            label: 'Rummy',
            icon: Icons.style_rounded,
          ),
          const SizedBox(height: AppDimensions.sm),
          // Two equal cards
          Row(
            children: [
              Expanded(
                child: _imgBox(
                  height: 100,
                  color: gridItems[1]['color'] as Color,
                  label: 'Cricket Games',
                  icon: Icons.sports_cricket_rounded,
                ),
              ),
              const SizedBox(width: AppDimensions.sm),
              Expanded(
                child: _imgBox(
                  height: 100,
                  color: gridItems[2]['color'] as Color,
                  label: 'Lottery',
                  icon: Icons.confirmation_number_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Horse Racing Full-width Banner
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildHorseRacingBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.md,
        AppDimensions.md,
        AppDimensions.md,
        0,
      ),
      child: Stack(
        children: [
          _imgBox(
            width: double.infinity,
            height: 110,
            color: const Color(0xFF4A2B0A),
            icon: Icons.directions_run_rounded,
            radius: AppDimensions.radiusLg,
          ),
          Positioned(
            top: 10,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Horse Racing',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Fantasy Sports Section
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildFantasySportsSection(
    BuildContext context,
    DashboardReady state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Center(
          child: Column(
            children: const [
              SizedBox(height: AppDimensions.lg),
              Text(
                'Fantasy Sports',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Build your team. Play smart. Win real rewards.',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        // League Cards (horizontal scroll)
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
            itemCount: state.leagues.length,
            itemBuilder: (_, i) {
              final isActive = i == state.selectedLeagueIndex;
              return GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.only(right: AppDimensions.sm),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 130,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusMd,
                      ),
                      color: isActive ? Colors.white : AppColors.secondary,
                      border: Border.all(
                        color: isActive ? AppColors.primary : Colors.white12,
                        width: isActive ? 2 : 1,
                      ),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          state.leagues[i].name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isActive ? Colors.black : Colors.white70,
                            fontSize: 12,
                            fontWeight: isActive
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        // Ongoing / Upcoming Tabs
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Row(
              children: ['Ongoing', 'Upcoming'].asMap().entries.map((e) {
                final isSelected = state.selectedMatchTab == e.key;
                return Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        context.read<DashboardBloc>().add(TabChanged(e.key)),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.background
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusMd,
                        ),
                        border: isSelected
                            ? Border.all(
                                color: AppColors.primary.withValues(alpha: 0.4),
                              )
                            : null,
                      ),
                      child: Text(
                        e.value,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.white54,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.sm),
        // Match Cards
        _buildMatchCards(
          state.selectedMatchTab == 0
              ? state.ongoingMatches
              : state.upcomingMatches,
        ),
      ],
    );
  }

  Widget _buildMatchCards(List<MatchCard> matches) {
    if (matches.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(AppDimensions.lg),
        child: Center(
          child: Text(
            'No matches available',
            style: TextStyle(color: Colors.white38),
          ),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
      itemCount: matches.length,
      itemBuilder: (_, i) {
        final m = matches[i];
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.sm),
          padding: const EdgeInsets.all(AppDimensions.md),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            children: [
              Text(
                m.date,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: AppDimensions.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _teamBadge(m.team1Short),
                  Column(
                    children: [
                      const Text(
                        'Match Starting In',
                        style: TextStyle(color: Colors.white38, fontSize: 11),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.countdown,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  _teamBadge(m.team2Short),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _teamBadge(String shortName) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.background,
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
          ),
          child: Center(
            child: Text(
              shortName,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          shortName,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Game Center
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildGameCenter(BuildContext context) {
    final buttons = [
      {'label': 'Leader\nBoard', 'icon': Icons.leaderboard_rounded},
      {'label': 'Wallet', 'icon': Icons.account_balance_wallet_rounded},
      {'label': 'Game\nHistory', 'icon': Icons.history_rounded},
      {'label': 'Levels', 'icon': Icons.military_tech_rounded},
    ];
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ...[
            const Text(
              'Game Center',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Manage everything you need, right here.',
              style: TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
          const SizedBox(height: AppDimensions.md),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.md,
              horizontal: AppDimensions.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: buttons.map((b) {
                return GestureDetector(
                  onTap: () {},
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMd,
                          ),
                        ),
                        child: Icon(
                          b['icon'] as IconData,
                          color: Colors.black,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        b['label'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Promotional Space
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildPromotionalSpace() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: const Center(
          child: Text(
            'Promotional Space',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Pure Luck — 4-per-row grid, 2 rows
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildPureLuck(BuildContext context, List<GameItem> games) {
    final colors = [
      const Color(0xFF1A237E),
      const Color(0xFF880E4F),
      const Color(0xFF1B5E20),
      const Color(0xFF4A148C),
      const Color(0xFF0D47A1),
      const Color(0xFF1B5E20),
      const Color(0xFFB71C1C),
      const Color(0xFF006064),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: AppDimensions.lg),
        const Text(
          'Pure Luck - Instant results.',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'No strategy. Just spin and see',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: AppDimensions.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.85,
            ),
            itemCount: games.length,
            itemBuilder: (_, i) {
              return Column(
                children: [
                  Expanded(
                    child: _imgBox(
                      color: i < colors.length
                          ? colors[i]
                          : AppColors.secondary,
                      label: games[i].name,
                      radius: AppDimensions.radiusMd,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    games[i].label ?? '',
                    style: const TextStyle(color: Colors.white38, fontSize: 9),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Bottom Navigation Bar
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildBottomNav(BuildContext context, DashboardReady state) {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.extension_rounded, 'label': 'Games'},
      {'icon': Icons.bar_chart_rounded, 'label': 'Leaderboard'},
      {'icon': Icons.person_rounded, 'label': 'Profile'},
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        border: Border(
          top: BorderSide(
            color: AppColors.primary.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: state.selectedBottomNav,
        onTap: (i) => context.read<DashboardBloc>().add(BottomNavChanged(i)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.white38,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: items
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item['icon'] as IconData),
                label: item['label'] as String,
              ),
            )
            .toList(),
      ),
    );
  }
}
