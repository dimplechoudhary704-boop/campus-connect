import 'package:flutter/material.dart';

class OpportunityDetailScreen extends StatelessWidget {
  const OpportunityDetailScreen({
    super.key,
    required this.data,
    required this.category,
  });

  final Map<String, dynamic> data;
  final String category;

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(category);
    final title = _text(['title', 'name', 'role'], 'Campus Opportunity');
    final organization = _text(
      ['company', 'organizer', 'owner', 'institution', 'instructor'],
      'Campus Connect',
    );
    final location = _text(['location', 'venue', 'city'], 'Remote');
    final reward = _text(['stipend', 'salary', 'price', 'fee', 'status'], 'Open');
    final date = _text(['date', 'posted', 'timeline', 'duration'], 'Flexible');
    final description = _text(
      ['description', 'details', 'summary'],
      'No description available.',
    );
    final tags = _tags();
    final image = (data['bannerUrl'] ?? data['imageUrl'] ?? '').toString();
    final showImage = image.startsWith('assets/');

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: const Color(0xFFF6F7FB),
                  foregroundColor: const Color(0xFF111827),
                  elevation: 0,
                  title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    wide ? 28 : 16,
                    12,
                    wide ? 28 : 16,
                    24,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: _AnimatedDetailShell(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: const Color(0xFFE5E7EB)),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF111827).withAlpha(18),
                                  blurRadius: 28,
                                  offset: const Offset(0, 18),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(22),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          const Color(0xFF111827),
                                          color.withAlpha(225),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: wide
                                        ? Row(
                                            children: [
                                              Expanded(
                                                flex: 6,
                                                child: _HeroCopy(
                                                  color: color,
                                                  title: title,
                                                  organization: organization,
                                                  category: category,
                                                  tags: tags,
                                                ),
                                              ),
                                              const SizedBox(width: 18),
                                              Expanded(
                                                flex: 4,
                                                child: _ImagePanel(
                                                  image: image,
                                                  showImage: showImage,
                                                  color: color,
                                                  category: category,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Column(
                                            children: [
                                              _ImagePanel(
                                                image: image,
                                                showImage: showImage,
                                                color: color,
                                                category: category,
                                              ),
                                              const SizedBox(height: 18),
                                              _HeroCopy(
                                                color: color,
                                                title: title,
                                                organization: organization,
                                                category: category,
                                                tags: tags,
                                              ),
                                            ],
                                          ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(22),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 12,
                                          runSpacing: 12,
                                          children: [
                                            _InfoTile(
                                              icon: Icons.location_on_outlined,
                                              label: 'Location',
                                              value: location,
                                              color: const Color(0xFF0F766E),
                                            ),
                                            _InfoTile(
                                              icon: Icons.calendar_month_outlined,
                                              label: 'Schedule',
                                              value: date,
                                              color: const Color(0xFF2563EB),
                                            ),
                                            _InfoTile(
                                              icon: Icons.bolt_rounded,
                                              label: _rewardLabel(category),
                                              value: reward,
                                              color: const Color(0xFFF97316),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        Row(
                                          children: [
                                            Container(
                                              width: 42,
                                              height: 42,
                                              decoration: BoxDecoration(
                                                color: color.withAlpha(24),
                                                borderRadius: BorderRadius.circular(14),
                                              ),
                                              child: Icon(Icons.notes_outlined, color: color),
                                            ),
                                            const SizedBox(width: 12),
                                            const Text(
                                              'Overview',
                                              style: TextStyle(
                                                color: Color(0xFF111827),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          description,
                                          maxLines: 6,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Color(0xFF374151),
                                            height: 1.55,
                                            fontSize: 15,
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: FilledButton.icon(
                                                onPressed: () {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        '${_actionLabel(category)} request sent',
                                                      ),
                                                    ),
                                                  );
                                                },
                                                icon: const Icon(Icons.rocket_launch_outlined),
                                                label: Text(_actionLabel(category)),
                                                style: FilledButton.styleFrom(
                                                  backgroundColor: const Color(0xFF111827),
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(18),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            IconButton(
                                              onPressed: () {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text('Saved $title')),
                                                );
                                              },
                                              icon: const Icon(Icons.bookmark_add_outlined),
                                              style: IconButton.styleFrom(
                                                backgroundColor: color.withAlpha(24),
                                                foregroundColor: color,
                                                fixedSize: const Size(52, 52),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _text(List<String> keys, String fallback) {
    for (final key in keys) {
      final value = data[key];
      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }
    return fallback;
  }

  List<String> _tags() {
    final raw = data['tags'] ?? data['skills'] ?? data['perks'];
    if (raw is List) {
      return raw.map((item) => item.toString()).where((item) => item.isNotEmpty).take(5).toList();
    }
    if (raw is String) {
      return raw.split(',').map((item) => item.trim()).where((item) => item.isNotEmpty).take(5).toList();
    }
    return [category.toUpperCase()];
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'workshop':
        return const Color(0xFF16A34A);
      case 'project':
        return const Color(0xFF9333EA);
      case 'event':
        return const Color(0xFFF97316);
      default:
        return const Color(0xFF2563EB);
    }
  }

  String _rewardLabel(String category) {
    switch (category) {
      case 'workshop':
        return 'Fee';
      case 'project':
        return 'Status';
      case 'event':
        return 'Entry';
      default:
        return 'Stipend';
    }
  }

  String _actionLabel(String category) {
    switch (category) {
      case 'workshop':
        return 'Register Now';
      case 'project':
        return 'Join Project';
      case 'event':
        return 'Book Spot';
      default:
        return 'Apply Now';
    }
  }
}

class _AnimatedDetailShell extends StatefulWidget {
  const _AnimatedDetailShell({required this.child});

  final Widget child;

  @override
  State<_AnimatedDetailShell> createState() => _AnimatedDetailShellState();
}

class _AnimatedDetailShellState extends State<_AnimatedDetailShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.035), end: Offset.zero)
            .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic)),
        child: widget.child,
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.color,
    required this.title,
    required this.organization,
    required this.category,
    required this.tags,
  });

  final Color color;
  final String title;
  final String organization;
  final String category;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DetailPill(label: category.toUpperCase(), color: color),
        const SizedBox(height: 14),
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          organization,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFD1D5DB),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tags.map((tag) => _DetailPill(label: tag, color: Colors.white)).toList(),
        ),
      ],
    );
  }
}

class _ImagePanel extends StatelessWidget {
  const _ImagePanel({
    required this.image,
    required this.showImage,
    required this.color,
    required this.category,
  });

  final String image;
  final bool showImage;
  final Color color;
  final String category;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.1,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(22),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withAlpha(42)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: showImage
              ? Image.asset(image, fit: BoxFit.cover)
              : Stack(
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color.withAlpha(210), const Color(0xFF111827)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Icon(_icon(category), color: Colors.white, size: 58),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  IconData _icon(String category) {
    switch (category) {
      case 'workshop':
        return Icons.school_outlined;
      case 'project':
        return Icons.folder_open_outlined;
      case 'event':
        return Icons.event_outlined;
      default:
        return Icons.work_outline;
    }
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withAlpha(22),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactInfoTile extends StatelessWidget {
  const _CompactInfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color.withAlpha(22),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Color(0xFF6B7280), fontSize: 11),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF111827),
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailPill extends StatelessWidget {
  const _DetailPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final white = color == Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: white ? Colors.white.withAlpha(32) : color.withAlpha(40),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: white ? Colors.white.withAlpha(48) : color.withAlpha(52)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: white ? Colors.white : color,
          fontWeight: FontWeight.w900,
          fontSize: 12,
        ),
      ),
    );
  }
}
