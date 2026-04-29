

import '../../../core/app_export.dart';

class ProfileCardStackWidget extends StatefulWidget {
  final List<Map<String, dynamic>> profiles;
  final int currentIndex;
  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;
  final VoidCallback onSuperLike;

  const ProfileCardStackWidget({
    super.key,
    required this.profiles,
    required this.currentIndex,
    required this.onSwipeLeft,
    required this.onSwipeRight,
    required this.onSuperLike,
  });

  @override
  State<ProfileCardStackWidget> createState() => _ProfileCardStackWidgetState();
}

class _ProfileCardStackWidgetState extends State<ProfileCardStackWidget>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  Offset _dragOffset = Offset.zero;
  double _dragAngle = 0;
  bool _isDragging = false;

  late AnimationController _snapController;
  late Animation<Offset> _snapAnimation;
  Offset _snapStart = Offset.zero;
  Offset _snapEnd = Offset.zero;

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _snapAnimation = Tween<Offset>(begin: Offset.zero, end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _snapController, curve: Curves.easeOutCubic),
        );
    _snapController.addListener(() {
      if (mounted) {
        setState(() {
          _dragOffset =
              Offset.lerp(_snapStart, _snapEnd, _snapAnimation.value.dx) ??
              Offset.zero;
        });
      }
    });
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
      _snapController.stop();
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset += details.delta;
      _dragAngle = _dragOffset.dx * 0.002;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    final threshold = 100.0;
    final velocity = details.velocity.pixelsPerSecond;

    if (_dragOffset.dx > threshold || velocity.dx > 500) {
      _flyOut(const Offset(1.5, 0));
      widget.onSwipeRight();
    } else if (_dragOffset.dx < -threshold || velocity.dx < -500) {
      _flyOut(const Offset(-1.5, 0));
      widget.onSwipeLeft();
    } else if (_dragOffset.dy < -threshold || velocity.dy < -500) {
      _flyOut(const Offset(0, -1.5));
      widget.onSuperLike();
    } else {
      _snapBack();
    }
  }

  void _flyOut(Offset direction) {
    final size = MediaQuery.of(context).size;
    _snapStart = _dragOffset;
    _snapEnd = Offset(
      direction.dx * size.width * 1.5,
      direction.dy * size.height * 1.5,
    );
    _snapAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0),
          end: const Offset(1, 0),
        ).animate(
          CurvedAnimation(parent: _snapController, curve: Curves.easeInCubic),
        );
    _snapController.forward(from: 0).then((_) {
      if (mounted) {
        setState(() {
          _dragOffset = Offset.zero;
          _dragAngle = 0;
          _isDragging = false;
        });
      }
    });
  }

  void _snapBack() {
    _snapStart = _dragOffset;
    _snapEnd = Offset.zero;
    _snapAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0),
          end: const Offset(1, 0),
        ).animate(
          CurvedAnimation(parent: _snapController, curve: Curves.easeOutBack),
        );
    _snapController.forward(from: 0).then((_) {
      if (mounted) {
        setState(() {
          _dragOffset = Offset.zero;
          _dragAngle = 0;
          _isDragging = false;
        });
      }
    });
  }

  double get _likeOpacity => (_dragOffset.dx / 80).clamp(0, 1).toDouble();
  double get _nopeOpacity => (-_dragOffset.dx / 80).clamp(0, 1).toDouble();
  double get _superLikeOpacity => (-_dragOffset.dy / 80).clamp(0, 1).toDouble();

  @override
  Widget build(BuildContext context) {
    final remaining = widget.profiles.length - widget.currentIndex;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Back card (index + 2)
          if (remaining > 2)
            _buildBackCard(
              widget.profiles[widget.currentIndex + 2],
              scale: 0.88,
              offsetY: -12,
            ),
          // Middle card (index + 1)
          if (remaining > 1)
            _buildBackCard(
              widget.profiles[widget.currentIndex + 1],
              scale: 0.94,
              offsetY: -6,
            ),
          // Top card (current)
          if (remaining > 0)
            GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              child: Transform.translate(
                offset: _dragOffset,
                child: Transform.rotate(
                  angle: _dragAngle,
                  child: _buildTopCard(widget.profiles[widget.currentIndex]),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBackCard(
    Map<String, dynamic> profile, {
    required double scale,
    required double offsetY,
  }) {
    return Transform.translate(
      offset: Offset(0, offsetY),
      child: Transform.scale(
        scale: scale,
        child: _ProfileCard(
          profile: profile,
          likeOpacity: 0,
          nopeOpacity: 0,
          superLikeOpacity: 0,
        ),
      ),
    );
  }

  Widget _buildTopCard(Map<String, dynamic> profile) {
    return _ProfileCard(
      profile: profile,
      likeOpacity: _likeOpacity,
      nopeOpacity: _nopeOpacity,
      superLikeOpacity: _superLikeOpacity,
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final Map<String, dynamic> profile;
  final double likeOpacity;
  final double nopeOpacity;
  final double superLikeOpacity;

  const _ProfileCard({
    required this.profile,
    required this.likeOpacity,
    required this.nopeOpacity,
    required this.superLikeOpacity,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardHeight = size.height * 0.58;

    return Container(
      width: double.infinity,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(102),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Profile image
            CustomImageWidget(
              imageUrl: profile['imageUrl'] as String,
              width: double.infinity,
              height: cardHeight,
              fit: BoxFit.cover,
              semanticLabel: profile['semanticLabel'] as String,
            ),

            // Gradient overlay
            Container(
              decoration: BoxDecoration(gradient: AppTheme.cardOverlayGradient),
            ),

            // LIKE overlay
            if (likeOpacity > 0)
              Positioned(
                top: 40,
                left: 20,
                child: Opacity(
                  opacity: likeOpacity,
                  child: Transform.rotate(
                    angle: -0.3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.success, width: 3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'LIKE',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.success,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // NOPE overlay
            if (nopeOpacity > 0)
              Positioned(
                top: 40,
                right: 20,
                child: Opacity(
                  opacity: nopeOpacity,
                  child: Transform.rotate(
                    angle: 0.3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.error, width: 3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'NOPE',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.error,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // SUPER LIKE overlay
            if (superLikeOpacity > 0)
              Positioned(
                bottom: 120,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: superLikeOpacity,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF00B4DB),
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'SUPER LIKE',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF00B4DB),
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Profile info at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${profile['name']}, ${profile['age']}',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              shadows: [
                                Shadow(color: Colors.black54, blurRadius: 8),
                              ],
                            ),
                          ),
                        ),
                        if (profile['isVerified'] as bool)
                          const Icon(
                            Icons.verified_rounded,
                            color: Color(0xFF00B4DB),
                            size: 22,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          size: 14,
                          color: Color(0xB3FFFFFF),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          profile['distance'] as String,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xB3FFFFFF),
                          ),
                        ),
                        const Spacer(),
                        _CompatibilityBadge(
                          score: profile['compatibility'] as int,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Interest chips
                    SizedBox(
                      height: 28,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            (profile['interests'] as List<String>).length,
                        separatorBuilder: (_, __) => const SizedBox(width: 6),
                        itemBuilder: (context, i) {
                          final interest =
                              (profile['interests'] as List<String>)[i];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(46),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: Colors.white.withAlpha(77),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              interest,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Premium badge
            if (profile['isPremium'] as bool)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                    ),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.workspace_premium_rounded,
                        size: 12,
                        color: Colors.white,
                      ),
                      SizedBox(width: 3),
                      Text(
                        'Gold',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CompatibilityBadge extends StatelessWidget {
  final int score;
  const _CompatibilityBadge({required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE8357A), Color(0xFFFF6B35)],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8357A).withAlpha(102),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite_rounded, size: 11, color: Colors.white),
          const SizedBox(width: 3),
          Text(
            '$score%',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
