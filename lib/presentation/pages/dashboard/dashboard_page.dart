import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/utils/dimensions.dart';
import '../../../logic/blocs/dashboard_bloc.dart';
import '../../../data/models/dashboard_models.dart';
import '../games/game_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // ─── placeholder image box helper ─────────────────────────────────────────
  static Widget _imgBox({
    double? width,
    double? height,
    double radius = 12,
    Color color = const Color(0xFF1E1E1E),
    String? label,
    String? imagePath,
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imagePath != null)
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(),
              ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (imagePath == null)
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
                      style: TextStyle(
                        color: imagePath != null
                            ? Colors.white
                            : Colors.white38,
                        fontSize: 10,
                        fontWeight: imagePath != null
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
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
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(AppAssets.userimage),
                fit: BoxFit.cover,
              ),
            ),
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
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                const SizedBox(width: 4),
                const Text(
                  '₹200',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: AppColors.primary,
                    size: 12,
                  ),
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
              children: [
                Text(
                  'Welcome to\nGamerz Bank',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                    fontSize: 24,
                    height: 22 / 24,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'One wallet. Endless wins.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.italic,
                    fontSize: 16,
                    height: 22 / 16,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '100% Secure and Trusted Platform...',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.italic,
                    fontSize: 6,
                    height: 22 / 6,
                    color: Colors.white,
                  ),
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
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Image.asset(
                  AppAssets.logo,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Text(
                    'GB',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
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
    // Map categories to images (placeholders for now)
    final images = [
      'assets/images/image1.jpg',
      'assets/images/image2.jpg',
      'assets/images/image3.jpg',
      'assets/images/image4.jpg',
      'assets/images/image5.jpg',
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
        itemCount: categories.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.only(right: 18),
            child: _buildCategoryCard(
              categories[i].name,
              images[i % images.length],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryCard(String name, String imagePath) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
            gradient: const LinearGradient(
              begin: Alignment(-0.5, -1.0), // Approx 162.66deg
              end: Alignment(0.5, 1.0),
              colors: [Color(0xFFFFE684), Color(0xFF796B32)],
              stops: [0.119, 0.9971],
            ),
          ),
          padding: const EdgeInsets.all(1), // 1px border
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1E1E1E),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.image, color: Colors.white24, size: 20),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Horizontal Banner Cards (IPL / FIFA etc.)
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildBannerCards(BuildContext context) {
    final bannerMeta = [
      {'label': 'FIFA', 'image': AppAssets.fifa},
      {'label': 'Indian Premier League', 'image': AppAssets.ipl},
      {'label': 'Sudoku', 'image': AppAssets.sudoku},
    ];
    return SizedBox(
      height: 183,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
        itemCount: bannerMeta.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.sm),
            child: _imgBox(
              width: 324,
              height: 183,
              imagePath: bannerMeta[i]['image'] as String,
              radius: 12,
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
        crossAxisAlignment: CrossAxisAlignment.center, // Center align
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isGold ? const Color(0xFFDFC55C) : Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              height: 22 / 18,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
                height: 22 / 10,
              ),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
      child: Column(
        children: [
          // enter1
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GameDetailPage(
                    title: 'Rummy',
                    imagePath: AppAssets.enter1,
                  ),
                ),
              );
            },
            child: _imgBox(
              width: 330,
              height: 121.91,
              imagePath: AppAssets.enter1,
              radius: 8,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),
          // enter2 and enter3
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GameDetailPage(
                        title: 'Cricket',
                        imagePath: AppAssets.worldcup,
                      ),
                    ),
                  );
                },
                child: _imgBox(
                  width: 156,
                  height: 120,
                  imagePath: AppAssets.enter2,
                  radius: 8,
                ),
              ),
              const SizedBox(width: AppDimensions.sm),
              _imgBox(
                width: 156,
                height: 120,
                imagePath: AppAssets.enter3,
                radius: 8,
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
        AppDimensions.sm, // Reduced top padding
        AppDimensions.md,
        0,
      ),
      child: Center(
        child: _imgBox(
          width: 330,
          height: 121.91,
          imagePath: AppAssets.enter4,
          radius: 8,
        ),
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
                  color: Color(0xFFDFC55C),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  height: 22 / 18,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Build your team. Play smart. Win real rewards.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  height: 22 / 10,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        // League Cards (horizontal scroll) - Updated with fantacy images
        SizedBox(
          height: 66,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
            children: [
              _imgBox(
                width: 140,
                height: 66,
                imagePath: AppAssets.fantacy1,
                radius: 8,
              ),
              const SizedBox(width: AppDimensions.sm),
              _imgBox(
                width: 140,
                height: 66,
                imagePath: AppAssets.fantacy2,
                radius: 8,
              ),
              const SizedBox(width: AppDimensions.sm),
              _imgBox(
                width: 140,
                height: 66,
                imagePath: AppAssets.fantacy3,
                radius: 8,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        // Combined Card for Tabs and Matches
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
          child: Center(
            child: Container(
              width: 327,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white10, width: 1),
                color: AppColors.secondary,
              ),
              child: Column(
                children: [
                  // Tab Bar Header
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.white10, width: 1),
                      ),
                    ),
                    child: Row(
                      children: ['Ongoing', 'Upcoming'].asMap().entries.map((
                        e,
                      ) {
                        final isSelected = state.selectedMatchTab == e.key;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => context.read<DashboardBloc>().add(
                              TabChanged(e.key),
                            ),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white.withValues(alpha: 0.05)
                                    : Colors.transparent,
                                borderRadius: e.key == 0
                                    ? const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                      )
                                    : const BorderRadius.only(
                                        topRight: Radius.circular(8),
                                      ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                e.value,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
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
                  // Match Cards List inside fixed container
                  Expanded(
                    child: _buildMatchCards(
                      state.selectedMatchTab == 0
                          ? state.ongoingMatches
                          : state.upcomingMatches,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMatchCards(List<MatchCard> matches) {
    if (matches.isEmpty) {
      return const Center(
        child: Text(
          'No matches available',
          style: TextStyle(color: Colors.white38),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: matches.length,
      itemBuilder: (_, i) {
        final m = matches[i];
        return Center(
          child: Container(
            width: 295,
            height: 110,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  m.date,
                  style: const TextStyle(color: Colors.white54, fontSize: 10),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _teamBadge(m.team1Short, isMi: true),
                    Column(
                      children: [
                        const Text(
                          'Match Starting In :',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.italic,
                            height: 22 / 10,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          m.countdown,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 16, // Keeping it 16 for space, but gold
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                    _teamBadge(m.team2Short, isCsk: true),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _teamBadge(String shortName, {bool isMi = false, bool isCsk = false}) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: Colors.white10),
          ),
          padding: const EdgeInsets.all(4),
          child: ClipOval(
            child: Image.asset(
              isMi
                  ? AppAssets.mi
                  : isCsk
                  ? AppAssets.csk
                  : AppAssets.logo,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          shortName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Game Center
  // ──────────────────────────────────────────────────────────────────────────
  Widget _buildGameCenter(BuildContext context) {
    final buttons = [
      {'label': 'Leader\nboard'},
      {'label': 'Wallet'},
      {'label': 'Game\nHistory'},
      {'label': 'Levels'},
    ];
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Game Center',
            style: TextStyle(
              color: Color(0xFFDFC55C),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              height: 22 / 18,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Manage everything you need, right here.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              height: 22 / 10,
            ),
          ),
          const SizedBox(height: AppDimensions.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: buttons.map((b) {
              return GestureDetector(
                onTap: () {},
                child: Container(
                  width: 72,
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDFC55C),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white10, width: 1),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    b['label']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.italic,
                      height: 14 / 12,
                    ),
                  ),
                ),
              );
            }).toList(),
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
            color: const Color(0xFFDFC55C).withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: const Center(
          child: Text(
            'Promotional Space',
            style: TextStyle(
              color: Color(0xFFDFC55C),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              height: 22 / 18,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: AppDimensions.lg),
        const Text(
          'Pure Luck - Instant results.',
          style: TextStyle(
            color: Color(0xFFDFC55C),
            fontSize: 18,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.italic,
            height: 22 / 18,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'No strategy. Just spin and see',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.italic,
            height: 22 / 10,
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
          child: Column(
            children: [
              // Row 1: game1 to game4
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPureLuckTile(AppAssets.game1, 'Game 01'),
                  _buildPureLuckTile(AppAssets.game2, 'Game 02'),
                  _buildPureLuckTile(AppAssets.game3, 'Game 03'),
                  _buildPureLuckTile(AppAssets.game4, 'Game 04'),
                ],
              ),
              const SizedBox(height: 12),
              // Row 2: game5 to game8
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPureLuckTile(AppAssets.game5, 'Game 05'),
                  _buildPureLuckTile(AppAssets.game6, 'Game 06'),
                  _buildPureLuckTile(AppAssets.game7, 'Game 07'),
                  _buildPureLuckTile(AppAssets.game8, 'Game 08'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPureLuckTile(String imagePath, String label) {
    return Column(
      children: [
        _buildPureLuckCard(imagePath),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.italic,
            height: 22 / 10,
          ),
        ),
      ],
    );
  }

  Widget _buildPureLuckCard(String imagePath) {
    return Container(
      width: 72,
      height: 84,
      padding: const EdgeInsets.all(1), // 1px border width
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          begin: Alignment(-0.5, -1.0), // ~162.66deg
          end: Alignment(0.5, 1.0),
          colors: [Color(0xFFFFE684), Color(0xFF796B32)],
          stops: [0.119, 0.9971],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(),
          ),
        ),
      ),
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
