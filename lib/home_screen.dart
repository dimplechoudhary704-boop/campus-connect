import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin_screen.dart';
import 'recruiter_screen.dart';
import 'internship_detail.dart';
import 'workshop_detail.dart';
import 'saved_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'more_screen.dart';
import 'opportunity_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  static const String _adminFallbackEmail = 'support@campusconect.com';

  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  late final AnimationController _introController;
  late final AnimationController _pulseController;

  final List<Map<String, dynamic>> _categories = [
    {
      'label': 'Internships',
      'collection': 'internships',
      'type': 'internship',
      'color': Colors.blue,
      'icon': Icons.work,
    },
    {
      'label': 'Workshops',
      'collection': 'workshops',
      'type': 'workshop',
      'color': Colors.green,
      'icon': Icons.school,
    },
    {
      'label': 'Projects',
      'collection': 'projects',
      'type': 'project',
      'color': Colors.purple,
      'icon': Icons.code,
    },
    {
      'label': 'Events',
      'collection': 'events',
      'type': 'event',
      'color': Colors.orange,
      'icon': Icons.event,
    },
  ];

  bool _isAdminUser = false;
  bool _isRecruiterUser = false;
  late final StreamSubscription<User?> _authSubscription;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    )..forward();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    )..repeat();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        _loadAdminAndRecruiterStatus(user);
      } else {
        setState(() {
          _isAdminUser = false;
          _isRecruiterUser = false;
        });
      }
    });
  }

  Future<void> _loadAdminAndRecruiterStatus(User user) async {
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final role = userDoc.data()?['role']?.toString().toLowerCase() ?? '';
      setState(() {
        _isAdminUser = role == 'admin' || _isAdminEmail(user.email);
        _isRecruiterUser = role == 'recruiter';
      });
    } catch (_) {
      setState(() {
        _isAdminUser = _isAdminEmail(user.email);
        _isRecruiterUser = false;
      });
    }
  }

  bool _isAdminEmail(String? email) {
    return email?.toLowerCase() == _adminFallbackEmail;
  }

  bool get _isAdmin => _isAdminUser;

  void _openAdminPanel() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AdminScreen()),
    ).then((_) async {
      await FirebaseAuth.instance.signOut();
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    });
  }

  void _openRecruiterPanel() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RecruiterScreen()),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _introController.dispose();
    _pulseController.dispose();
    _authSubscription.cancel();
    super.dispose();
  }

  Color _alpha(Color color, double opacity) =>
      color.withAlpha((opacity * 255).round());

  void _showContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Contact Support'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Email: support@campusconnect.com'),
              SizedBox(height: 8),
              Text('Phone: +1 (555) 123-4567'),
              SizedBox(height: 8),
              Text('Address: 123 Campus Street, Education City, EC 12345'),
              SizedBox(height: 16),
              Text('We\'re here to help! Reach out to us anytime.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('About Campus Connected'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Campus Connected is your gateway to campus opportunities.'),
              SizedBox(height: 8),
              Text(
                'Discover internships, workshops, projects, and events tailored for students.',
              ),
              SizedBox(height: 8),
              Text('Connect with your campus community and build your future.'),
              SizedBox(height: 16),
              Text('Version 1.0.0'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Terms & Conditions'),
          content: const SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Terms of Service',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 12),
                Text(
                  '1. Acceptance of Terms\n'
                  'By accessing and using Campus Connected, you accept and agree to be bound by the terms and provision of this agreement.\n\n'
                  '2. Use License\n'
                  'Permission is granted to temporarily use Campus Connected for personal, non-commercial transitory viewing only.\n\n'
                  '3. Disclaimer\n'
                  'The materials on Campus Connected are provided on an \'as is\' basis. Campus Connected makes no warranties, expressed or implied.\n\n'
                  '4. Limitations\n'
                  'In no event shall Campus Connected be liable for any damages arising out of the use or inability to use our services.\n\n'
                  '5. Privacy Policy\n'
                  'Your privacy is important to us. Please review our Privacy Policy, which also governs your use of Campus Connected.',
                  style: TextStyle(fontSize: 14, height: 1.5),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  List<Widget> get _pageList => [
    _buildDashboard(),
    _buildOpportunitiesPage(),
    ProfileScreen(
      isAdmin: _isAdmin,
      onSaved: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SavedScreen()),
        );
      },
      onExploreProjects: () => setState(() => _selectedIndex = 1),
      onAccountSettings: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account settings coming soon')),
        );
      },
      onActivityHistory: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Activity history coming soon')),
        );
      },
      onAdminPanel: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AdminScreen()),
        );
      },
      onContact: () => _showContactDialog(context),
      onLogout: () async {
        await FirebaseAuth.instance.signOut();
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      },
    ),
    MoreScreen(
      isAdmin: _isAdmin,
      isRecruiter: _isRecruiterUser,
      onDashboard: () => setState(() => _selectedIndex = 0),
      onOpportunities: () => setState(() => _selectedIndex = 1),
      onProfile: () => setState(() => _selectedIndex = 2),
      onSaved: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SavedScreen()),
        );
      },
      onContact: () => _showContactDialog(context),
      onTerms: () => _showTermsDialog(context),
      onAdminPanel: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AdminScreen()),
        );
      },
      onRecruiterPanel: _openRecruiterPanel,
      onLogout: () async {
        await FirebaseAuth.instance.signOut();
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      },
    ),
  ];

  Widget _buildSearchBar({bool compact = false}) {
    return Container(
      height: compact ? 54 : 58,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(compact ? 16 : 18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111827).withAlpha(10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: const InputDecoration(
          hintText: 'Search internships, workshops, projects...',
          prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF6B7280)),
          suffixIcon: Icon(Icons.tune_rounded, color: Color(0xFF111827)),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildMetricCard(
    String title,
    IconData icon,
    Color color,
    Stream<int> stream,
  ) {
    return StreamBuilder<int>(
      stream: stream,
      builder: (context, snapshot) {
        final count = snapshot.data?.toString() ?? '--';
        return _HoverLift(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: color.withAlpha(24)),
              boxShadow: [
                BoxShadow(
                  color: color.withAlpha(18),
                  blurRadius: 20,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: color.withAlpha(24),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(icon, color: color),
                    ),
                    const Spacer(),
                    Icon(Icons.trending_up_rounded, color: color, size: 20),
                  ],
                ),
                const Spacer(),
                Text(
                  count,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  snapshot.hasData ? 'Live campus data' : 'Loading count',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDashboard() {
    final isWide = MediaQuery.sizeOf(context).width >= 960;
    final horizontalPadding = isWide ? 32.0 : 18.0;
    final metricCards = [
      _buildMetricCard(
        'Internships',
        Icons.work_outline,
        const Color(0xFF2563EB),
        FirebaseFirestore.instance
            .collection('internships')
            .snapshots()
            .map((snap) => snap.size),
      ),
      _buildMetricCard(
        'Workshops',
        Icons.school_outlined,
        const Color(0xFF16A34A),
        FirebaseFirestore.instance
            .collection('workshops')
            .snapshots()
            .map((snap) => snap.size),
      ),
      _buildMetricCard(
        'Projects',
        Icons.code_rounded,
        const Color(0xFF9333EA),
        FirebaseFirestore.instance
            .collection('projects')
            .snapshots()
            .map((snap) => snap.size),
      ),
      _buildMetricCard(
        'Events',
        Icons.calendar_month_outlined,
        const Color(0xFFF97316),
        FirebaseFirestore.instance
            .collection('events')
            .snapshots()
            .map((snap) => snap.size),
      ),
    ];

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          isWide ? 24 : 16,
          horizontalPadding,
          88,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBar(isWide),
            const SizedBox(height: 22),
            _AnimatedIn(
              controller: _introController,
              interval: const Interval(0.0, 0.55),
              child: _buildHeroPanel(isWide),
            ),
            const SizedBox(height: 22),
            _AnimatedIn(
              controller: _introController,
              interval: const Interval(0.15, 0.72),
              child: isWide
                  ? Row(
                      children: [
                        Expanded(child: _buildSearchBar()),
                        const SizedBox(width: 12),
                        _buildFilterChip('Remote'),
                        const SizedBox(width: 10),
                        _buildFilterChip('With stipend'),
                        const SizedBox(width: 10),
                        _buildFilterChip('Certificate'),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSearchBar(compact: true),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            _buildFilterChip('Remote'),
                            _buildFilterChip('With stipend'),
                            _buildFilterChip('Certificate'),
                          ],
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 22),
            _buildSectionTitle(
              'Campus Snapshot',
              'View all',
              () => setState(() => _selectedIndex = 1),
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isWide ? 4 : 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: isWide ? 1.35 : 1.02,
              children: metricCards,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(
              'Featured Opportunities',
              'Explore',
              () => setState(() => _selectedIndex = 1),
            ),
            const SizedBox(height: 12),
            isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _categories.take(3).map((category) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: _buildFeaturedCard(category),
                        ),
                      );
                    }).toList(),
                  )
                : Column(
                    children: _categories
                        .take(3)
                        .map((category) => _buildFeaturedCard(category))
                        .toList(),
                  ),
            const SizedBox(height: 24),
            if (_isAdmin)
              _buildProfileOption(
                Icons.admin_panel_settings,
                'Admin Panel',
                _openAdminPanel,
                badgeColor: Colors.deepPurple,
              ),
            const SizedBox(height: 24),
            _buildSectionTitle(
              'Quick Actions',
              'More',
              () => setState(() => _selectedIndex = 3),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildQuickAction(
                    'Saved Items',
                    Icons.bookmark,
                    Colors.amber,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SavedScreen()),
                      );
                    },
                  ),
                  const SizedBox(width: 16),
                  _buildQuickAction(
                    'Contact Support',
                    Icons.contact_support,
                    Colors.teal,
                    () {
                      _showContactDialog(context);
                    },
                  ),
                  const SizedBox(width: 16),
                  _buildQuickAction(
                    'Terms & Policy',
                    Icons.rule,
                    Colors.indigo,
                    () {
                      _showTermsDialog(context);
                    },
                  ),
                  const SizedBox(width: 16),
                  _buildQuickAction('About Us', Icons.info, Colors.pink, () {
                    _showAboutDialog(context);
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          width: 160,
          height: 110,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _alpha(Colors.grey, 0.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: _alpha(color, 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedCard(Map<String, dynamic> category) {
    final color = category['color'] as Color;
    return _HoverLift(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withAlpha(24)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF111827).withAlpha(14),
              blurRadius: 18,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => setState(() => _selectedIndex = 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      category['icon'] as IconData,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setState(() => _selectedIndex = 1),
                    icon: const Icon(Icons.arrow_forward_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                category['label'] as String,
                style: const TextStyle(
                  color: Color(0xFF111827),
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Explore new opportunities designed for your campus journey.',
                style: TextStyle(color: Color(0xFF6B7280), height: 1.4),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildSmallTag('Live', color),
                  _buildSmallTag('Recommended', color),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(bool isWide) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [Color(0xFF111827), Color(0xFF374151)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Text(
              'C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Campus Connect',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              Text(
                isWide
                    ? 'Discover, apply, and grow on campus'
                    : 'Your campus hub',
                style: const TextStyle(color: Color(0xFF6B7280)),
              ),
            ],
          ),
        ),
        _buildIconBubble(Icons.notifications_none_rounded, () {}),
        const SizedBox(width: 10),
        _buildIconBubble(Icons.bookmark_border_rounded, () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SavedScreen()),
          );
        }),
      ],
    );
  }

  Widget _buildHeroPanel(bool isWide) {
    final heroText = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(32),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withAlpha(46)),
          ),
          child: const Text(
            'Spring 2026 opportunities are live',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Find the next move for your campus journey.',
          style: TextStyle(
            color: Colors.white,
            fontSize: isWide ? 42 : 30,
            height: 1.08,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Internships, workshops, projects, and events shaped into one fast dashboard.',
          style: TextStyle(color: Color(0xFFD1D5DB), fontSize: 16, height: 1.5),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => setState(() => _selectedIndex = 1),
              icon: const Icon(Icons.explore_outlined, size: 18),
              label: const Text('Explore'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF111827),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SavedScreen()),
              ),
              icon: const Icon(Icons.bookmark_outline, size: 18),
              label: const Text('Saved'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF111827),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final liveCard = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(34),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withAlpha(48)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bolt_rounded, color: Color(0xFFFFD166)),
              SizedBox(width: 8),
              Text(
                'Live Match',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Frontend Intern',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '92% profile match / 15 applicants',
            style: TextStyle(color: Color(0xFFD1D5DB)),
          ),
          SizedBox(height: 18),
          _ProgressLine(label: 'Skill fit', value: 0.92),
          SizedBox(height: 12),
          _ProgressLine(label: 'Deadline', value: 0.64),
        ],
      ),
    );

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final wave = math.sin(_pulseController.value * math.pi * 2);
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(isWide ? 30 : 22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              colors: [Color(0xFF101828), Color(0xFF334155), Color(0xFF0F766E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A).withAlpha(56),
                blurRadius: 30,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -20 + wave * 8,
                top: -28 - wave * 6,
                child: _GlowCircle(size: isWide ? 190 : 140),
              ),
              Positioned(
                right: isWide ? 210 : 80,
                bottom: -42 + wave * 5,
                child: _GlowCircle(
                  size: isWide ? 120 : 82,
                  color: const Color(0xFFFFB703),
                ),
              ),
              child!,
            ],
          ),
        );
      },
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: heroText),
                const SizedBox(width: 28),
                Expanded(flex: 2, child: liveCard),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [heroText, const SizedBox(height: 24), liveCard],
            ),
    );
  }

  Widget _buildSectionTitle(String title, String action, VoidCallback onTap) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF111827),
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }

  Widget _buildIconBubble(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF111827),
        fixedSize: const Size(46, 46),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF111827),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildSmallTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withAlpha(22),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildOpportunitiesPage() {
    return DefaultTabController(
      length: _categories.length,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildExploreHero(),
              const SizedBox(height: 18),
              _buildSearchBar(),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF111827).withAlpha(12),
                      blurRadius: 18,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: TabBar(
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: const Color(0xFF111827),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: const Color(0xFF6B7280),
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                  tabs: _categories
                      .map(
                        (category) => Tab(
                          height: 58,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(category['icon'] as IconData, size: 20),
                              const SizedBox(width: 8),
                              Text(category['label'] as String),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: TabBarView(
                  children: _categories
                      .map(
                        (category) => _buildOpportunityList(
                          category['collection'] as String,
                          category['type'] as String,
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExploreHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF101828), Color(0xFF1E293B), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111827).withAlpha(42),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 720;
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(32),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white.withAlpha(46)),
                ),
                child: const Text(
                  'Battle cards for every campus opportunity',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Pick your next challenge.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  height: 1.05,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Internships, workshops, projects, and events redesigned for faster scanning and action.',
                style: TextStyle(color: Color(0xFFD1D5DB), height: 1.45),
              ),
            ],
          );

          final stats = Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: compact ? WrapAlignment.start : WrapAlignment.end,
            children: const [
              _ExploreStat(label: 'Live', value: '4 lanes'),
              _ExploreStat(label: 'Mode', value: 'Battle cards'),
              _ExploreStat(label: 'Action', value: 'Apply fast'),
            ],
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [content, const SizedBox(height: 18), stats],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: content),
              const SizedBox(width: 20),
              stats,
            ],
          );
        },
      ),
    );
  }

  void _openOpportunity(Map<String, dynamic> data, String type) {
    if (type == 'internship') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => InternshipDetail(data: data)),
      );
    } else if (type == 'workshop') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => WorkshopDetail(data: data)),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OpportunityViewScreen(data: data, category: type),
        ),
      );
    }
  }

  Widget _buildEmptyBattleState(String collection) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(18),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 42,
              color: Color(0xFF6B7280),
            ),
            const SizedBox(height: 12),
            Text(
              'No ${collection[0].toUpperCase()}${collection.substring(1)} found',
              style: const TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Try another category or clear your search query.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingBattleCards() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 96),
      itemCount: 3,
      separatorBuilder: (context, index) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        return Container(
          height: 178,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildProfileOption(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color badgeColor = Colors.blue,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _alpha(badgeColor, 0.15),
          child: Icon(icon, color: badgeColor),
        ),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget _buildOpportunityList(String collection, String type) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection(collection).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingBattleCards();
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error loading $collection'));
        }

        final docs = snapshot.data!.docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          if (_searchQuery.isEmpty) return true;
          final query = _searchQuery.toLowerCase();
          return data.values.any((value) {
            if (value is String) {
              return value.toLowerCase().contains(query);
            }
            return false;
          });
        }).toList();

        if (docs.isEmpty) {
          return _buildEmptyBattleState(collection);
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final useGrid = constraints.maxWidth >= 980;
            if (useGrid) {
              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(0, 8, 0, 96),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.85,
                ),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final data = docs[index].data() as Map<String, dynamic>;
                  return _AnimatedIn(
                    controller: _introController,
                    interval: Interval(
                      (0.08 + index * 0.04).clamp(0.0, 0.72),
                      1.0,
                    ),
                    child: _buildCategoryCard(data, type),
                  );
                },
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(0, 8, 0, 96),
              itemCount: docs.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final data = docs[index].data() as Map<String, dynamic>;
                return _AnimatedIn(
                  controller: _introController,
                  interval: Interval(
                    (0.08 + index * 0.04).clamp(0.0, 0.72),
                    1.0,
                  ),
                  child: _buildCategoryCard(data, type),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> data, String type) {
    final category = _categories.firstWhere(
      (category) => category['type'] == type,
      orElse: () => _categories.first,
    );
    final color = category['color'] as Color;
    final icon = category['icon'] as IconData;
    final title = data['title'] ?? data['name'] ?? data['role'] ?? 'No Title';
    final description =
        data['description'] ??
        data['details'] ??
        data['summary'] ??
        'No description available.';
    final subtitle =
        data['company'] ??
        data['organizer'] ??
        data['owner'] ??
        data['institution'] ??
        'No organization';
    final location = data['location'] ?? data['city'] ?? 'Remote';
    final salary =
        data['salary'] ?? data['stipend'] ?? data['compensation'] ?? '';
    final posted = data['posted'] ?? data['date'] ?? '';

    final tags = <String>[];
    final rawTags = data['tags'];
    if (rawTags is List) {
      tags.addAll(rawTags.map((item) => item.toString()));
    } else if (rawTags is String) {
      tags.addAll(rawTags.split(',').map((item) => item.trim()));
    }
    if (tags.isEmpty) {
      tags.add(type == 'internship' ? 'INTERNSHIP' : type.toUpperCase());
      if (data['mode'] != null) {
        tags.add(data['mode'].toString().toUpperCase());
      }
    }

    return _BattleOpportunityCard(
      color: color,
      icon: icon,
      categoryLabel: category['label'] as String,
      type: type,
      title: title.toString(),
      subtitle: subtitle.toString(),
      description: description.toString(),
      location: location.toString(),
      reward: salary.toString().isNotEmpty ? salary.toString() : 'Growth XP',
      posted: posted.toString(),
      tags: tags.take(4).toList(),
      onOpen: () => _openOpportunity(data, type),
      onSave: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Saved $title')));
      },
    );
  }

  Widget _buildBody(double width) {
    final isLargeScreen = width >= 1000;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Row(
        children: [
          if (isLargeScreen) _buildNavigationRail(),
          Expanded(child: _pageList[_selectedIndex]),
        ],
      ),
      bottomNavigationBar: isLargeScreen ? null : _buildMobileNav(),
    );
  }

  Widget _buildNavigationRail() {
    return Container(
      width: 94,
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 18),
            _buildRailItem(Icons.dashboard_rounded, 'Home', 0),
            _buildRailItem(Icons.explore_rounded, 'Explore', 1),
            _buildRailItem(Icons.person_rounded, 'Profile', 2),
            _buildRailItem(Icons.more_horiz_rounded, 'More', 3),
          ],
        ),
      ),
    );
  }

  Widget _buildRailItem(IconData icon, String label, int index) {
    final selected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => setState(() => _selectedIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 66,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF111827) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: selected ? Colors.white : const Color(0xFF6B7280),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF6B7280),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileNav() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          _buildMobileNavItem(Icons.dashboard_rounded, 'Home', 0),
          _buildMobileNavItem(Icons.explore_rounded, 'Explore', 1),
          _buildMobileNavItem(Icons.person_rounded, 'Profile', 2),
          _buildMobileNavItem(Icons.more_horiz_rounded, 'More', 3),
        ],
      ),
    );
  }

  Widget _buildMobileNavItem(IconData icon, String label, int index) {
    final selected = _selectedIndex == index;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() => _selectedIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 54,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF111827) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: selected ? Colors.white : const Color(0xFF6B7280),
              ),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF6B7280),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return _buildBody(constraints.maxWidth);
      },
    );
  }
}

class _AnimatedIn extends StatelessWidget {
  const _AnimatedIn({
    required this.controller,
    required this.interval,
    required this.child,
  });

  final AnimationController controller;
  final Interval interval;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: controller, curve: interval);
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
            ),
        child: child,
      ),
    );
  }
}

class _HoverLift extends StatefulWidget {
  const _HoverLift({required this.child});

  final Widget child;

  @override
  State<_HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<_HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.03 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.size, this.color = const Color(0xFF38BDF8)});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withAlpha(46),
      ),
    );
  }
}

class _ProgressLine extends StatelessWidget {
  const _ProgressLine({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 8,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation(Color(0xFFFFD166)),
          ),
        ),
      ],
    );
  }
}

class _ExploreStat extends StatelessWidget {
  const _ExploreStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(34),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withAlpha(44)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 12),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _BattleOpportunityCard extends StatefulWidget {
  const _BattleOpportunityCard({
    required this.color,
    required this.icon,
    required this.categoryLabel,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.location,
    required this.reward,
    required this.posted,
    required this.tags,
    required this.onOpen,
    required this.onSave,
  });

  final Color color;
  final IconData icon;
  final String categoryLabel;
  final String type;
  final String title;
  final String subtitle;
  final String description;
  final String location;
  final String reward;
  final String posted;
  final List<String> tags;
  final VoidCallback onOpen;
  final VoidCallback onSave;

  @override
  State<_BattleOpportunityCard> createState() => _BattleOpportunityCardState();
}

class _BattleOpportunityCardState extends State<_BattleOpportunityCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.015 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: widget.onOpen,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: widget.color.withAlpha(_hovered ? 90 : 28),
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withAlpha(_hovered ? 44 : 18),
                  blurRadius: _hovered ? 30 : 18,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 520;
                final header = Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: widget.color,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: widget.color.withAlpha(70),
                            blurRadius: 18,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Icon(widget.icon, color: Colors.white),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF111827),
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            widget.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF6B7280),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.posted.isNotEmpty && !compact)
                      _BattlePill(
                        label: widget.posted,
                        color: const Color(0xFF64748B),
                      ),
                  ],
                );

                final metadata = Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _BattlePill(
                      label: widget.categoryLabel,
                      color: widget.color,
                    ),
                    _BattlePill(
                      label: widget.location,
                      color: const Color(0xFF0F766E),
                      icon: Icons.location_on_outlined,
                    ),
                    _BattlePill(
                      label: widget.reward,
                      color: const Color(0xFFF97316),
                      icon: Icons.bolt_rounded,
                    ),
                    ...widget.tags
                        .where((tag) => tag.trim().isNotEmpty)
                        .map(
                          (tag) => _BattlePill(label: tag, color: widget.color),
                        ),
                  ],
                );

                final actionRow = Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: widget.onOpen,
                        icon: const Icon(
                          Icons.sports_martial_arts_rounded,
                          size: 18,
                        ),
                        label: Text(_primaryActionLabel(widget.type)),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF111827),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: widget.onSave,
                      icon: const Icon(Icons.bookmark_add_outlined),
                      style: IconButton.styleFrom(
                        backgroundColor: widget.color.withAlpha(24),
                        foregroundColor: widget.color,
                        fixedSize: const Size(50, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                    ),
                  ],
                );

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    header,
                    const SizedBox(height: 14),
                    metadata,
                    const SizedBox(height: 14),
                    Expanded(
                      child: Text(
                        widget.description,
                        maxLines: compact ? 2 : 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF374151),
                          height: 1.45,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    actionRow,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  String _primaryActionLabel(String type) {
    switch (type) {
      case 'workshop':
        return 'Join Battle';
      case 'project':
        return 'View Quest';
      case 'event':
        return 'Enter Event';
      default:
        return 'Apply Now';
    }
  }
}

class _BattlePill extends StatelessWidget {
  const _BattlePill({required this.label, required this.color, this.icon});

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withAlpha(22),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(34)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class OpportunityViewScreen extends StatelessWidget {
  final Map<String, dynamic> data;
  final String category;

  const OpportunityViewScreen({
    super.key,
    required this.data,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return OpportunityDetailScreen(data: data, category: category);
  }
}

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Contact Support',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text('Email: support@campusconnect.com'),
            SizedBox(height: 8),
            Text('Phone: +91 12345 67890'),
            SizedBox(height: 8),
            Text('Office: College Campus, Main Building, Room 101'),
            SizedBox(height: 16),
            Text(
              'Need help? Our team is available from 9 AM to 6 PM on weekdays.',
            ),
          ],
        ),
      ),
    );
  }
}

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms & Conditions')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: const SingleChildScrollView(
          child: Text(
            'Terms and Conditions\n\n'
            'Welcome to Campus Connect. By using this application, you agree to follow college policies and keep your profile information accurate. '
            'Your data may be used to personalize opportunities and provide better campus services. '
            'Do not share your login credentials with others. Continued use implies acceptance of these terms.',
            style: TextStyle(fontSize: 16, height: 1.5),
          ),
        ),
      ),
    );
  }
}
