import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isAdmin,
    required this.onSaved,
    required this.onExploreProjects,
    required this.onAccountSettings,
    required this.onActivityHistory,
    required this.onAdminPanel,
    required this.onContact,
    required this.onLogout,
  });

  final bool isAdmin;
  final VoidCallback onSaved;
  final VoidCallback onExploreProjects;
  final VoidCallback onAccountSettings;
  final VoidCallback onActivityHistory;
  final VoidCallback onAdminPanel;
  final VoidCallback onContact;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    
    if (user == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.login, size: 80, color: Colors.grey),
              const SizedBox(height: 16),
              const Text('Please log in first'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                child: const Text('Go to Login'),
              ),
            ],
          ),
        ),
      );
    }

    final displayName = user.displayName?.trim().isNotEmpty == true
        ? user.displayName!.trim()
        : 'Campus Member';
    final email = user.email ?? '';
    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'C';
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
          _ProfileHeader(
            displayName: displayName,
            email: email,
            initial: initial,
            isAdmin: isAdmin,
            onContact: onContact,
            onSaved: onSaved,
          ),
          const SizedBox(height: 22),
          _SectionHeader(
            title: 'Project Hub',
            action: 'Explore',
            onTap: onExploreProjects,
          ),
          const SizedBox(height: 12),
          _ProjectGrid(isWide: isWide, onExploreProjects: onExploreProjects),
          const SizedBox(height: 24),
          const _SectionHeader(title: 'Account', action: ''),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.bookmark_border_rounded,
            title: 'Saved Items',
            subtitle: 'Internships, workshops, projects, and events you saved',
            color: const Color(0xFF2563EB),
            onTap: onSaved,
          ),
          _ActionTile(
            icon: Icons.settings_outlined,
            title: 'Account Settings',
            subtitle: 'Profile preferences and campus account controls',
            color: const Color(0xFF0F766E),
            onTap: onAccountSettings,
          ),
          _ActionTile(
            icon: Icons.timeline_rounded,
            title: 'Activity History',
            subtitle: 'Recently viewed opportunities and project actions',
            color: const Color(0xFF9333EA),
            onTap: onActivityHistory,
          ),
          _ActionTile(
            icon: Icons.contact_support_outlined,
            title: 'Contact Support',
            subtitle:
                'Get help with applications, saved items, or profile data',
            color: const Color(0xFFF97316),
            onTap: onContact,
          ),
          if (isAdmin)
            _ActionTile(
              icon: Icons.admin_panel_settings_outlined,
              title: 'Admin Panel',
              subtitle: 'Manage campus opportunities and project listings',
              color: const Color(0xFF6D28D9),
              onTap: onAdminPanel,
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Logout'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFDC2626),
              side: const BorderSide(color: Color(0xFFFCA5A5)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.displayName,
    required this.email,
    required this.initial,
    required this.isAdmin,
    required this.onContact,
    required this.onSaved,
  });

  final String displayName;
  final String email;
  final String initial;
  final bool isAdmin;
  final VoidCallback onContact;
  final VoidCallback onSaved;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF111827), Color(0xFF334155), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111827).withAlpha(48),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 650;
          final identity = Row(
            children: [
              Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha(30),
                  border: Border.all(
                    color: Colors.white.withAlpha(70),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Color(0xFFD1D5DB)),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        const _StatusPill(
                          label: 'Campus Member',
                          icon: Icons.verified_user_outlined,
                        ),
                        const _StatusPill(
                          label: 'Connected',
                          icon: Icons.wifi_tethering_rounded,
                        ),
                        if (isAdmin)
                          const _StatusPill(
                            label: 'Admin',
                            icon: Icons.shield_outlined,
                          ),
                      ],
                    ),
                  ],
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
                onPressed: onSaved,
                icon: const Icon(Icons.bookmark_border_rounded, size: 18),
                label: const Text('Saved'),
                style: _headerButtonStyle(),
              ),
              FilledButton.icon(
                onPressed: onContact,
                icon: const Icon(Icons.support_agent_rounded, size: 18),
                label: const Text('Support'),
                style: _headerButtonStyle(),
              ),
            ],
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [identity, const SizedBox(height: 18), actions],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: identity),
              const SizedBox(width: 18),
              actions,
            ],
          );
        },
      ),
    );
  }

  ButtonStyle _headerButtonStyle() {
    return FilledButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF111827),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}

class _ProjectGrid extends StatelessWidget {
  const _ProjectGrid({required this.isWide, required this.onExploreProjects});

  final bool isWide;
  final VoidCallback onExploreProjects;

  @override
  Widget build(BuildContext context) {
    final cards = [
      _ProjectCard(
        title: 'Open Projects',
        value: '76',
        subtitle: 'Find teams and build with classmates',
        icon: Icons.code_rounded,
        color: const Color(0xFF9333EA),
        onTap: onExploreProjects,
      ),
      _ProjectCard(
        title: 'Team Matches',
        value: '12',
        subtitle: 'Suggested collaborators for your interests',
        icon: Icons.groups_2_outlined,
        color: const Color(0xFF2563EB),
        onTap: onExploreProjects,
      ),
      _ProjectCard(
        title: 'Portfolio Ready',
        value: '4',
        subtitle: 'Projects you can showcase after completion',
        icon: Icons.workspace_premium_outlined,
        color: const Color(0xFFF97316),
        onTap: onExploreProjects,
      ),
    ];

    if (isWide) {
      return Row(
        children: cards
            .map(
              (card) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: card,
                ),
              ),
            )
            .toList(),
      );
    }

    return Column(
      children: cards
          .map(
            (card) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: card,
            ),
          )
          .toList(),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1,
        duration: const Duration(milliseconds: 180),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: widget.onTap,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: widget.color.withAlpha(26)),
              boxShadow: [
                BoxShadow(
                  color: widget.color.withAlpha(_hovered ? 42 : 18),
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
                    Icon(Icons.arrow_forward_rounded, color: widget.color),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  widget.value,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.subtitle,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    height: 1.35,
                  ),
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

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.action = '', this.onTap});

  final String title;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
        if (action.isNotEmpty)
          TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(34),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withAlpha(40)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
