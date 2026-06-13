import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({
    super.key,
    required this.isAdmin,
    required this.isRecruiter,
    required this.onDashboard,
    required this.onOpportunities,
    required this.onProfile,
    required this.onSaved,
    required this.onContact,
    required this.onTerms,
    required this.onAdminPanel,
    required this.onRecruiterPanel,
    required this.onLogout,
  });

  final bool isAdmin;
  final bool isRecruiter;
  final VoidCallback onDashboard;
  final VoidCallback onOpportunities;
  final VoidCallback onProfile;
  final VoidCallback onSaved;
  final VoidCallback onContact;
  final VoidCallback onTerms;
  final VoidCallback onAdminPanel;
  final VoidCallback onRecruiterPanel;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          isWide ? 32 : 18,
          24,
          isWide ? 32 : 18,
          96,
        ),
        children: [
          _MoreHero(onOpportunities: onOpportunities, onSaved: onSaved),
          const SizedBox(height: 22),
          _SectionTitle(title: 'Campus Shortcuts'),
          const SizedBox(height: 12),
          _ShortcutGrid(
            isWide: isWide,
            children: [
              _ShortcutCard(
                title: 'Dashboard',
                subtitle: 'Your campus snapshot',
                icon: Icons.dashboard_rounded,
                color: const Color(0xFF2563EB),
                onTap: onDashboard,
              ),
              _ShortcutCard(
                title: 'Explore',
                subtitle: 'Find opportunities',
                icon: Icons.explore_rounded,
                color: const Color(0xFF16A34A),
                onTap: onOpportunities,
              ),
              _ShortcutCard(
                title: 'Profile',
                subtitle: 'Account and projects',
                icon: Icons.person_rounded,
                color: const Color(0xFF9333EA),
                onTap: onProfile,
              ),
              _ShortcutCard(
                title: 'Saved',
                subtitle: 'Bookmarked items',
                icon: Icons.bookmark_rounded,
                color: const Color(0xFFF97316),
                onTap: onSaved,
              ),
            ],
          ),
          const SizedBox(height: 24),
          _SectionTitle(title: 'Help & Policies'),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.contact_support_outlined,
            title: 'Contact Support',
            subtitle:
                'Get help with applications, projects, workshops, and account access',
            color: const Color(0xFF0F766E),
            onTap: onContact,
          ),
          _ActionTile(
            icon: Icons.rule_rounded,
            title: 'Terms & Conditions',
            subtitle:
                'Read usage rules, privacy notes, and campus platform guidelines',
            color: const Color(0xFF4F46E5),
            onTap: onTerms,
          ),
          _ActionTile(
            icon: Icons.workspace_premium_outlined,
            title: 'Certificates & Portfolio',
            subtitle:
                'Track project-ready achievements and future showcase items',
            color: const Color(0xFFCA8A04),
            onTap: onOpportunities,
          ),
          if (isAdmin)
            _ActionTile(
              icon: Icons.admin_panel_settings_outlined,
              title: 'Admin Panel',
              subtitle:
                  'Manage campus listings, projects, internships, workshops, and events',
              color: const Color(0xFF6D28D9),
              onTap: onAdminPanel,
            ),
          if (isRecruiter)
            _ActionTile(
              icon: Icons.work_outline_rounded,
              title: 'Recruiter Panel',
              subtitle:
                  'Post internships, workshops, manage applications and profile',
              color: const Color(0xFFEA580C),
              onTap: onRecruiterPanel,
            ),
          const SizedBox(height: 22),
          _DangerZone(onLogout: onLogout),
        ],
      ),
    );
  }
}

class _MoreHero extends StatelessWidget {
  const _MoreHero({required this.onOpportunities, required this.onSaved});

  final VoidCallback onOpportunities;
  final VoidCallback onSaved;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF101828), Color(0xFF334155), Color(0xFF0F766E)],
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
          final compact = constraints.maxWidth < 650;
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(36),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: Colors.white.withAlpha(48)),
                ),
                child: const Icon(Icons.apps_rounded, color: Colors.white),
              ),
              const SizedBox(height: 18),
              const Text(
                'Everything else, organized.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Jump between campus tools, support, saved items, policies, and account actions.',
                style: TextStyle(
                  color: Color(0xFFD1D5DB),
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
            ],
          );

          final actions = Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: compact ? WrapAlignment.start : WrapAlignment.end,
            children: [
              FilledButton.icon(
                onPressed: onOpportunities,
                icon: const Icon(Icons.explore_outlined, size: 18),
                label: const Text('Explore'),
                style: _heroButtonStyle(),
              ),
              FilledButton.icon(
                onPressed: onSaved,
                icon: const Icon(Icons.bookmark_outline, size: 18),
                label: const Text('Saved'),
                style: _heroButtonStyle(),
              ),
            ],
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [content, const SizedBox(height: 18), actions],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: content),
              const SizedBox(width: 20),
              actions,
            ],
          );
        },
      ),
    );
  }

  ButtonStyle _heroButtonStyle() {
    return FilledButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF111827),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid({required this.isWide, required this.children});

  final bool isWide;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isWide ? 4 : 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: isWide ? 1.2 : 0.98,
      children: children,
    );
  }
}

class _ShortcutCard extends StatefulWidget {
  const _ShortcutCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  State<_ShortcutCard> createState() => _ShortcutCardState();
}

class _ShortcutCardState extends State<_ShortcutCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.025 : 1,
        duration: const Duration(milliseconds: 180),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: widget.onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: widget.color.withAlpha(26)),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withAlpha(_hovered ? 42 : 16),
                  blurRadius: _hovered ? 28 : 18,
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
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: widget.color.withAlpha(24),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(widget.icon, color: widget.color),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: widget.color,
                      size: 20,
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF6B7280), height: 1.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111827).withAlpha(12),
            blurRadius: 18,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: color.withAlpha(24),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}

class _DangerZone extends StatelessWidget {
  const _DangerZone({required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBFB),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444).withAlpha(22),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.logout_rounded, color: Color(0xFFDC2626)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Logout',
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Sign out from Campus Connect on this device',
                  style: TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: onLogout,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF111827),
        fontSize: 20,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}
