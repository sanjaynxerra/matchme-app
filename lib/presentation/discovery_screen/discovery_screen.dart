

import '../../core/app_export.dart';
import '../../widgets/app_navigation.dart';
import './widgets/discovery_app_bar_widget.dart';
import './widgets/match_overlay_widget.dart';
import './widgets/profile_card_stack_widget.dart';
import './widgets/swipe_action_buttons_widget.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  int _navIndex = 0;
  bool _showMatchOverlay = false;
  Map<String, dynamic>? _matchedProfile;

  late AnimationController _matchOverlayController;
  late Animation<double> _matchOverlayAnimation;

  final List<Map<String, dynamic>> _profileMaps = [
    {
      'id': 'p1',
      'name': 'Sofia Reyes',
      'age': 26,
      'distance': '2 km away',
      'compatibility': 94,
      'bio':
          'Passionate photographer & weekend hiker. Looking for someone to explore hidden cafés and mountain trails with 🏔️',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_129249b07-1772098151028.png',
      'semanticLabel':
          'Young Latina woman with long dark hair smiling outdoors in natural lighting',
      'interests': ['Photography', 'Hiking', 'Coffee', 'Travel'],
      'isVerified': true,
      'isPremium': false,
      'isOnline': true,
      'location': 'San Francisco, CA',
    },
    {
      'id': 'p2',
      'name': 'Priya Sharma',
      'age': 28,
      'distance': '5 km away',
      'compatibility': 87,
      'bio':
          'Software engineer by day, salsa dancer by night. Foodie who loves trying new restaurants 💃',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1913f35be-1772338583996.png',
      'semanticLabel':
          'South Asian woman with dark hair in a colorful outfit smiling confidently',
      'interests': ['Dancing', 'Tech', 'Food', 'Music'],
      'isVerified': true,
      'isPremium': true,
      'isOnline': false,
      'location': 'Oakland, CA',
    },
    {
      'id': 'p3',
      'name': 'Amara Diallo',
      'age': 25,
      'distance': '8 km away',
      'compatibility': 82,
      'bio':
          'Art curator & yoga enthusiast. Believe in deep conversations and spontaneous road trips 🎨',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_11117c36e-1772711935309.png',
      'semanticLabel':
          'West African woman with natural hair wearing artistic clothing in an urban setting',
      'interests': ['Art', 'Yoga', 'Reading', 'Road Trips'],
      'isVerified': false,
      'isPremium': false,
      'isOnline': true,
      'location': 'Berkeley, CA',
    },
    {
      'id': 'p4',
      'name': 'Yuki Tanaka',
      'age': 27,
      'distance': '12 km away',
      'compatibility': 79,
      'bio':
          'Marine biologist & sushi connoisseur. Looking for a co-pilot for life adventures 🌊',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1c9d388b8-1773093286066.png',
      'semanticLabel':
          'Japanese woman with short hair in casual attire near a waterfront',
      'interests': ['Ocean', 'Science', 'Cooking', 'Anime'],
      'isVerified': true,
      'isPremium': false,
      'isOnline': true,
      'location': 'Sausalito, CA',
    },
    {
      'id': 'p5',
      'name': 'Isabela Costa',
      'age': 24,
      'distance': '3 km away',
      'compatibility': 91,
      'bio':
          'Brazilian architect with a weakness for sunsets and strong espresso ☕️',
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_18ad3186b-1773081267842.png',
      'semanticLabel':
          'Brazilian woman with wavy hair and warm smile in an outdoor cafe setting',
      'interests': ['Architecture', 'Coffee', 'Sunsets', 'Design'],
      'isVerified': true,
      'isPremium': true,
      'isOnline': false,
      'location': 'San Francisco, CA',
    },
  ];

  List<Map<String, dynamic>> _profiles = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _profiles = List.from(_profileMaps);
    _matchOverlayController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _matchOverlayAnimation = CurvedAnimation(
      parent: _matchOverlayController,
      curve: Curves.easeOutBack,
    );
  }

  @override
  void dispose() {
    _matchOverlayController.dispose();
    super.dispose();
  }

  void _handleSwipeLeft() {
    // TODO: Replace with Supabase dislike recording
    if (_currentIndex < _profiles.length) {
      setState(() => _currentIndex++);
    }
  }

  void _handleSwipeRight() {
    // TODO: Replace with Supabase like recording + match detection
    if (_currentIndex < _profiles.length) {
      final profile = _profiles[_currentIndex];
      final isMatch = profile['compatibility'] as int > 85;
      setState(() => _currentIndex++);
      if (isMatch) {
        _showMatch(profile);
      }
    }
  }

  void _handleSuperLike() {
    // TODO: Replace with Supabase super like recording
    if (_currentIndex < _profiles.length) {
      setState(() => _currentIndex++);
    }
  }

  void _handleRewind() {
    // TODO: Replace with Supabase rewind (premium feature)
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  void _handleBoost() {
    // TODO: Replace with Supabase boost feature
    _showBoostDialog();
  }

  void _showMatch(Map<String, dynamic> profile) {
    setState(() {
      _matchedProfile = profile;
      _showMatchOverlay = true;
    });
    _matchOverlayController.forward(from: 0);
  }

  void _hideMatch() {
    _matchOverlayController.reverse().then((_) {
      if (mounted) {
        setState(() {
          _showMatchOverlay = false;
          _matchedProfile = null;
        });
      }
    });
  }

  void _showBoostDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _BoostBottomSheet(),
    );
  }

  void _onNavTap(int index) {
    // TODO: Replace with Riverpod/Bloc for production
    setState(() => _navIndex = index);
    if (index == 2) {
      Navigator.pushNamed(context, AppRoutes.chatScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      extendBody: true,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
          ),
          if (_showMatchOverlay && _matchedProfile != null)
            MatchOverlayWidget(
              profile: _matchedProfile!,
              animation: _matchOverlayAnimation,
              onKeepSwiping: _hideMatch,
              onSendMessage: () {
                _hideMatch();
                Navigator.pushNamed(context, AppRoutes.chatScreen);
              },
            ),
        ],
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Column(
      children: [
        const DiscoveryAppBarWidget(),
        Expanded(
          child: _currentIndex >= _profiles.length
              ? _buildEmptyDiscovery()
              : Column(
                  children: [
                    Expanded(
                      child: ProfileCardStackWidget(
                        profiles: _profiles,
                        currentIndex: _currentIndex,
                        onSwipeLeft: _handleSwipeLeft,
                        onSwipeRight: _handleSwipeRight,
                        onSuperLike: _handleSuperLike,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SwipeActionButtonsWidget(
                      onRewind: _handleRewind,
                      onNope: _handleSwipeLeft,
                      onSuperLike: _handleSuperLike,
                      onLike: _handleSwipeRight,
                      onBoost: _handleBoost,
                      canRewind: _currentIndex > 0,
                    ),
                    const SizedBox(height: 96),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    final size = MediaQuery.of(context).size;
    return Row(
      children: [
        // Card stack (60%)
        SizedBox(
          width: size.width * 0.6,
          child: Column(
            children: [
              const DiscoveryAppBarWidget(),
              Expanded(
                child: _currentIndex >= _profiles.length
                    ? _buildEmptyDiscovery()
                    : Column(
                        children: [
                          Expanded(
                            child: ProfileCardStackWidget(
                              profiles: _profiles,
                              currentIndex: _currentIndex,
                              onSwipeLeft: _handleSwipeLeft,
                              onSwipeRight: _handleSwipeRight,
                              onSuperLike: _handleSuperLike,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SwipeActionButtonsWidget(
                            onRewind: _handleRewind,
                            onNope: _handleSwipeLeft,
                            onSuperLike: _handleSuperLike,
                            onLike: _handleSwipeRight,
                            onBoost: _handleBoost,
                            canRewind: _currentIndex > 0,
                          ),
                          const SizedBox(height: 96),
                        ],
                      ),
              ),
            ],
          ),
        ),
        // Detail panel (40%)
        if (_currentIndex < _profiles.length)
          Expanded(child: _buildTabletDetailPanel(_profiles[_currentIndex])),
      ],
    );
  }

  Widget _buildTabletDetailPanel(Map<String, dynamic> profile) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.glassBorder, width: 1),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${profile['name']}, ${profile['age']}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              profile['location'] as String,
              style: TextStyle(fontSize: 14, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 16),
            _compatibilityBar(profile['compatibility'] as int),
            const SizedBox(height: 20),
            Text(
              'About',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              profile['bio'] as String,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Interests',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: (profile['interests'] as List<String>)
                  .map((i) => _interestChip(i))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _compatibilityBar(int score) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withAlpha(38),
            AppTheme.secondary.withAlpha(26),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primary.withAlpha(64), width: 1),
      ),
      child: Row(
        children: [
          const Icon(Icons.favorite_rounded, color: AppTheme.primary, size: 18),
          const SizedBox(width: 8),
          Text(
            '$score% Compatibility',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
          const Spacer(),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: score / 100,
              backgroundColor: AppTheme.surfaceVariant,
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _interestChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.glassOverlay,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.glassBorder, width: 1),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          color: AppTheme.textSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildEmptyDiscovery() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0x14E8357A),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.explore_off_rounded,
                size: 40,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'You\'ve seen everyone nearby',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Expand your distance filter or check back soon for new profiles',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textMuted,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () => setState(() => _currentIndex = 0),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('See Profiles Again'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoostBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.glassBorder, width: 1),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.textDisabled,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.bolt_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Boost Your Profile',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Be the top profile in your area for 30 minutes and get 10x more matches',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textMuted,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(14),
                child: const Center(
                  child: Text(
                    'Boost Now — \$4.99',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Maybe Later',
              style: TextStyle(color: AppTheme.textMuted),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
