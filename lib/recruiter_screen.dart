import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'demo_data.dart';
import 'login_screen.dart';

class RecruiterScreen extends StatefulWidget {
  const RecruiterScreen({super.key});

  @override
  State<RecruiterScreen> createState() => _RecruiterScreenState();
}

class _RecruiterScreenState extends State<RecruiterScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  bool _isSaving = false;
  String _editingId = '';
  String _editingCollection = '';
  late final AnimationController _introController;

  final _internTitleController = TextEditingController();
  final _internCompanyController = TextEditingController();
  final _internLocationController = TextEditingController();
  final _internDurationController = TextEditingController();
  final _internStipendController = TextEditingController();
  final _internSkillsController = TextEditingController();
  final _internDescriptionController = TextEditingController();

  final _workshopTitleController = TextEditingController();
  final _workshopInstructorController = TextEditingController();
  final _workshopDateController = TextEditingController();
  final _workshopLocationController = TextEditingController();
  final _workshopDescriptionController = TextEditingController();

  final _projectTitleController = TextEditingController();
  final _projectOwnerController = TextEditingController();
  final _projectTechController = TextEditingController();
  final _projectTimelineController = TextEditingController();
  final _projectSummaryController = TextEditingController();

  final _eventTitleController = TextEditingController();
  final _eventOrganizerController = TextEditingController();
  final _eventDateController = TextEditingController();
  final _eventVenueController = TextEditingController();
  final _eventDescriptionController = TextEditingController();
  String _selectedEventBanner = eventBannerAssets.first;

  final _recruiterNameController = TextEditingController();
  final _recruiterCompanyController = TextEditingController();
  final _recruiterEmailController = TextEditingController();
  final _recruiterPhoneController = TextEditingController();

  User? currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _loadRecruiterProfile();
  }

  Future<void> _loadRecruiterProfile() async {
    if (currentUser == null) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('recruiters')
          .doc(currentUser!.uid)
          .get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        _recruiterNameController.text = data['name'] ?? '';
        _recruiterCompanyController.text = data['company'] ?? '';
        _recruiterEmailController.text =
            data['email'] ?? currentUser!.email ?? '';
        _recruiterPhoneController.text = data['phone'] ?? '';
      } else {
        _recruiterEmailController.text = currentUser!.email ?? '';
      }
    } catch (e) {
      debugPrint('Error loading recruiter profile: $e');
    }
  }

  Future<void> _saveRecruiterProfile() async {
    if (currentUser == null) return;
    try {
      setState(() => _isSaving = true);
      await FirebaseFirestore.instance
          .collection('recruiters')
          .doc(currentUser!.uid)
          .set({
            'name': _recruiterNameController.text.trim(),
            'company': _recruiterCompanyController.text.trim(),
            'email': _recruiterEmailController.text.trim(),
            'phone': _recruiterPhoneController.text.trim(),
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error saving profile: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _seedRecruiterDemoData() async {
    if (currentUser == null) return;
    try {
      setState(() => _isSaving = true);
      await seedDemoCampusData(
        recruiterId: currentUser!.uid,
        recruiterEmail: currentUser!.email ?? 'tk123456@gmail.com',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Demo data added to Firebase from recruiter panel.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Demo data add failed: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _saveOpportunity(
    String collection,
    Map<String, dynamic> data,
  ) async {
    if (currentUser == null) return;
    try {
      setState(() => _isSaving = true);
      data['recruiterId'] = currentUser!.uid;
      data['recruiterEmail'] = currentUser!.email;
      data['updatedAt'] = FieldValue.serverTimestamp();
      data.putIfAbsent('createdAt', () => FieldValue.serverTimestamp());

      if (_editingId.isNotEmpty && _editingCollection == collection) {
        await FirebaseFirestore.instance
            .collection(collection)
            .doc(_editingId)
            .update(data);
      } else {
        await FirebaseFirestore.instance.collection(collection).add(data);
      }
      _clearFormFields();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${collection[0].toUpperCase()}${collection.substring(1)} saved!',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error saving: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _clearFormFields() {
    _internTitleController.clear();
    _internCompanyController.clear();
    _internLocationController.clear();
    _internDurationController.clear();
    _internStipendController.clear();
    _internSkillsController.clear();
    _internDescriptionController.clear();
    _workshopTitleController.clear();
    _workshopInstructorController.clear();
    _workshopDateController.clear();
    _workshopLocationController.clear();
    _workshopDescriptionController.clear();
    _projectTitleController.clear();
    _projectOwnerController.clear();
    _projectTechController.clear();
    _projectTimelineController.clear();
    _projectSummaryController.clear();
    _eventTitleController.clear();
    _eventOrganizerController.clear();
    _eventDateController.clear();
    _eventVenueController.clear();
    _eventDescriptionController.clear();
    _selectedEventBanner = eventBannerAssets.first;
    setState(() {
      _editingId = '';
      _editingCollection = '';
    });
  }

  void _startEditing(String collection, QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    setState(() {
      _editingId = doc.id;
      _editingCollection = collection;
      if (collection == 'internships') {
        _selectedTab = 0;
        _internTitleController.text = data['title'] ?? '';
        _internCompanyController.text = data['company'] ?? '';
        _internLocationController.text = data['location'] ?? '';
        _internDurationController.text = data['duration'] ?? '';
        _internStipendController.text = data['stipend'] ?? '';
        final skills = data['skills'];
        _internSkillsController.text = skills is List
            ? skills.join(', ')
            : (skills ?? '').toString();
        _internDescriptionController.text = data['description'] ?? '';
      } else if (collection == 'workshops') {
        _selectedTab = 1;
        _workshopTitleController.text = data['title'] ?? '';
        _workshopInstructorController.text = data['instructor'] ?? '';
        _workshopDateController.text = data['date'] ?? '';
        _workshopLocationController.text = data['location'] ?? '';
        _workshopDescriptionController.text = data['description'] ?? '';
      } else if (collection == 'projects') {
        _selectedTab = 2;
        _projectTitleController.text = data['title'] ?? '';
        _projectOwnerController.text = data['owner'] ?? '';
        _projectTechController.text = data['technology'] ?? '';
        _projectTimelineController.text = data['timeline'] ?? '';
        _projectSummaryController.text =
            data['summary'] ?? data['description'] ?? '';
      } else if (collection == 'events') {
        _selectedTab = 3;
        _eventTitleController.text = data['title'] ?? '';
        _eventOrganizerController.text = data['organizer'] ?? '';
        _eventDateController.text = data['date'] ?? '';
        _eventVenueController.text = data['venue'] ?? data['location'] ?? '';
        _eventDescriptionController.text = data['description'] ?? '';
        final banner = data['bannerUrl']?.toString() ?? eventBannerAssets.first;
        _selectedEventBanner = eventBannerAssets.contains(banner)
            ? banner
            : eventBannerAssets.first;
      }
    });
  }

  Future<void> _deleteOpportunity(String collection, String docId) async {
    try {
      await FirebaseFirestore.instance
          .collection(collection)
          .doc(docId)
          .delete();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Deleted from $collection')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error deleting: $e')));
    }
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _introController.dispose();
    _internTitleController.dispose();
    _internCompanyController.dispose();
    _internLocationController.dispose();
    _internDurationController.dispose();
    _internStipendController.dispose();
    _internSkillsController.dispose();
    _internDescriptionController.dispose();
    _workshopTitleController.dispose();
    _workshopInstructorController.dispose();
    _workshopDateController.dispose();
    _workshopLocationController.dispose();
    _workshopDescriptionController.dispose();
    _projectTitleController.dispose();
    _projectOwnerController.dispose();
    _projectTechController.dispose();
    _projectTimelineController.dispose();
    _projectSummaryController.dispose();
    _eventTitleController.dispose();
    _eventOrganizerController.dispose();
    _eventDateController.dispose();
    _eventVenueController.dispose();
    _eventDescriptionController.dispose();
    _recruiterNameController.dispose();
    _recruiterCompanyController.dispose();
    _recruiterEmailController.dispose();
    _recruiterPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 980;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Row(
        children: [
          if (isWide) _buildRail(),
          Expanded(child: _buildContent()),
        ],
      ),
      bottomNavigationBar: isWide ? null : _buildBottomNav(),
    );
  }

  Widget _buildRail() {
    return Container(
      width: 104,
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 18),
            _buildLogo(),
            const SizedBox(height: 18),
            _navItem(Icons.work_outline, 'Interns', 0),
            _navItem(Icons.school_outlined, 'Workshops', 1),
            _navItem(Icons.folder_open_outlined, 'Projects', 2),
            _navItem(Icons.event_outlined, 'Events', 3),
            _navItem(Icons.groups_2_outlined, 'Apps', 4),
            _navItem(Icons.person_outline, 'Profile', 5),
            const Spacer(),
            IconButton(
              onPressed: _logout,
              icon: const Icon(Icons.logout_rounded),
              tooltip: 'Logout',
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFFFEBEE),
                foregroundColor: const Color(0xFFDC2626),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.business_center_rounded, color: Colors.white),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final selected = _selectedTab == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => setState(() => _selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 68,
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
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
      color: Colors.white,
      child: Row(
        children: [
          _bottomItem(Icons.work_outline, 'Interns', 0),
          _bottomItem(Icons.school_outlined, 'Workshops', 1),
          _bottomItem(Icons.folder_open_outlined, 'Projects', 2),
          _bottomItem(Icons.event_outlined, 'Events', 3),
          _bottomItem(Icons.person_outline, 'Profile', 5),
        ],
      ),
    );
  }

  Widget _bottomItem(IconData icon, String label, int index) {
    final selected = _selectedTab == index;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() => _selectedTab = index),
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
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTab) {
      case 0:
        return _sectionScaffold(
          title: 'Recruit Internship Arena',
          subtitle: 'Create roles, manage postings, and scout student talent.',
          icon: Icons.work_outline,
          color: const Color(0xFF2563EB),
          child: _buildInternshipsSection(),
        );
      case 1:
        return _sectionScaffold(
          title: 'Workshop Command Center',
          subtitle:
              'Publish learning sessions and keep workshop details fresh.',
          icon: Icons.school_outlined,
          color: const Color(0xFF16A34A),
          child: _buildWorkshopsSection(),
        );
      case 2:
        return _sectionScaffold(
          title: 'Project Launch Desk',
          subtitle: 'Publish project ideas, team openings, and build tracks.',
          icon: Icons.folder_open_outlined,
          color: const Color(0xFF9333EA),
          child: _buildProjectsSection(),
        );
      case 3:
        return _sectionScaffold(
          title: 'Event Publishing Studio',
          subtitle: 'Create events with local banner assets, no Firebase Storage needed.',
          icon: Icons.event_outlined,
          color: const Color(0xFFF97316),
          child: _buildEventsSection(),
        );
      case 4:
        return _sectionScaffold(
          title: 'Applications Pipeline',
          subtitle: 'Review student interest and track application status.',
          icon: Icons.groups_2_outlined,
          color: const Color(0xFF9333EA),
          child: _buildApplicationsSection(),
        );
      case 5:
        return _sectionScaffold(
          title: 'Recruiter Profile',
          subtitle: 'Keep company and contact information ready for students.',
          icon: Icons.person_outline,
          color: const Color(0xFFF97316),
          child: _buildProfileSection(),
        );
      default:
        return const Center(child: Text('Unknown section'));
    }
  }

  Widget _sectionScaffold({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 96),
        children: [
          _AnimatedIn(
            controller: _introController,
            child: _HeroPanel(
              title: title,
              subtitle: subtitle,
              icon: icon,
              color: color,
              onLogout: _logout,
            ),
          ),
          const SizedBox(height: 22),
          child,
        ],
      ),
    );
  }

  Widget _buildInternshipsSection() {
    return _TwoColumn(
      left: _buildInternshipForm(),
      right: _PostedPanel(
        title: 'Your Posted Internships',
        subtitle: 'Edit or remove active roles',
        child: _buildOpportunitiesList('internships'),
      ),
    );
  }

  Widget _buildWorkshopsSection() {
    return _TwoColumn(
      left: _buildWorkshopForm(),
      right: _PostedPanel(
        title: 'Your Posted Workshops',
        subtitle: 'Manage sessions and schedules',
        child: _buildOpportunitiesList('workshops'),
      ),
    );
  }

  Widget _buildProjectsSection() {
    return _TwoColumn(
      left: _buildProjectForm(),
      right: _PostedPanel(
        title: 'Your Posted Projects',
        subtitle: 'Manage project openings and build tracks',
        child: _buildOpportunitiesList('projects'),
      ),
    );
  }

  Widget _buildEventsSection() {
    return _TwoColumn(
      left: _buildEventForm(),
      right: _PostedPanel(
        title: 'Your Posted Events',
        subtitle: 'Local image assets are saved as Firebase paths',
        child: _buildOpportunitiesList('events'),
      ),
    );
  }

  Widget _buildApplicationsSection() {
    return _PanelCard(
      title: 'Student Applications',
      subtitle: 'Applications submitted to your opportunities',
      icon: Icons.assignment_turned_in_outlined,
      color: const Color(0xFF9333EA),
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('applications')
            .where('recruiterId', isEqualTo: currentUser?.uid)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Padding(
              padding: EdgeInsets.all(28),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final apps = snapshot.data!.docs;
          if (apps.isEmpty) {
            return const _EmptyState(
              icon: Icons.inbox_outlined,
              title: 'No applications yet',
              subtitle: 'Applications will appear here once students apply.',
            );
          }
          return Column(
            children: apps.map((doc) {
              final app = doc.data() as Map<String, dynamic>;
              return _ApplicationCard(app: app);
            }).toList(),
          );
        },
      ),
    );
  }

  Widget _buildProfileSection() {
    return _PanelCard(
      title: 'Company Profile',
      subtitle: 'This information is visible to students',
      icon: Icons.badge_outlined,
      color: const Color(0xFFF97316),
      child: Column(
        children: [
          _buildTextField(
            _recruiterNameController,
            'Full Name',
            Icons.person_outline,
          ),
          _buildTextField(
            _recruiterCompanyController,
            'Company Name',
            Icons.business_outlined,
          ),
          _buildTextField(
            _recruiterEmailController,
            'Email',
            Icons.mail_outline,
          ),
          _buildTextField(
            _recruiterPhoneController,
            'Phone Number',
            Icons.phone_outlined,
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _isSaving ? null : _seedRecruiterDemoData,
              icon: const Icon(Icons.dataset_outlined),
              label: const Text('Add Demo Data to Firebase'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isSaving ? null : _saveRecruiterProfile,
              icon: const Icon(Icons.save_outlined),
              label: Text(_isSaving ? 'Saving...' : 'Save Profile'),
              style: _primaryButtonStyle(const Color(0xFFF97316)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectForm() {
    return _PanelCard(
      title: _editingCollection == 'projects'
          ? 'Update Project'
          : 'Post New Project',
      subtitle: 'Project title, tech stack, timeline, and summary',
      icon: Icons.folder_open_outlined,
      color: const Color(0xFF9333EA),
      child: Column(
        children: [
          _buildTextField(
            _projectTitleController,
            'Project Title',
            Icons.folder_open_outlined,
          ),
          _buildTextField(
            _projectOwnerController,
            'Owner / Club',
            Icons.groups_outlined,
          ),
          _buildTextField(
            _projectTechController,
            'Technology',
            Icons.code_outlined,
          ),
          _buildTextField(
            _projectTimelineController,
            'Timeline',
            Icons.schedule_outlined,
          ),
          _buildTextField(
            _projectSummaryController,
            'Summary',
            Icons.notes_outlined,
            maxLines: 4,
          ),
          const SizedBox(height: 6),
          _formActions(
            color: const Color(0xFF9333EA),
            label: _editingId.isEmpty ? 'Post Project' : 'Update Project',
            onSubmit: () {
              _saveOpportunity('projects', {
                'title': _projectTitleController.text.trim(),
                'owner': _projectOwnerController.text.trim(),
                'technology': _projectTechController.text.trim(),
                'timeline': _projectTimelineController.text.trim(),
                'status': 'Open',
                'summary': _projectSummaryController.text.trim(),
                'description': _projectSummaryController.text.trim(),
                'tags': _projectTechController.text
                    .trim()
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList(),
                'imageUrl': 'assets/event_banners/hackathon.png',
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEventForm() {
    return _PanelCard(
      title: _editingCollection == 'events' ? 'Update Event' : 'Post New Event',
      subtitle: 'Event details with bundled local image banners',
      icon: Icons.event_outlined,
      color: const Color(0xFFF97316),
      child: Column(
        children: [
          _buildTextField(
            _eventTitleController,
            'Event Title',
            Icons.event_outlined,
          ),
          _buildTextField(
            _eventOrganizerController,
            'Organizer',
            Icons.business_outlined,
          ),
          _buildTextField(
            _eventDateController,
            'Date',
            Icons.calendar_month_outlined,
          ),
          _buildTextField(
            _eventVenueController,
            'Venue',
            Icons.location_on_outlined,
          ),
          _buildBannerPicker(),
          _buildTextField(
            _eventDescriptionController,
            'Description',
            Icons.notes_outlined,
            maxLines: 4,
          ),
          const SizedBox(height: 6),
          _formActions(
            color: const Color(0xFFF97316),
            label: _editingId.isEmpty ? 'Post Event' : 'Update Event',
            onSubmit: () {
              _saveOpportunity('events', {
                'title': _eventTitleController.text.trim(),
                'organizer': _eventOrganizerController.text.trim(),
                'date': _eventDateController.text.trim(),
                'venue': _eventVenueController.text.trim(),
                'location': _eventVenueController.text.trim(),
                'type': 'Campus Event',
                'price': 'Free',
                'description': _eventDescriptionController.text.trim(),
                'bannerUrl': _selectedEventBanner,
                'perks': ['Certificate', 'Networking'],
                'tags': ['Event', 'Campus'],
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBannerPicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: _selectedEventBanner,
        items: eventBannerAssets
            .map(
              (asset) => DropdownMenuItem(
                value: asset,
                child: Text(asset.split('/').last.replaceAll('.png', '')),
              ),
            )
            .toList(),
        onChanged: (value) {
          if (value != null) {
            setState(() => _selectedEventBanner = value);
          }
        },
        decoration: InputDecoration(
          labelText: 'Local Event Banner',
          prefixIcon: const Icon(Icons.image_outlined),
          filled: true,
          fillColor: const Color(0xFFF9FAFB),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
      ),
    );
  }

  Widget _buildInternshipForm() {
    return _PanelCard(
      title: _editingCollection == 'internships'
          ? 'Update Internship'
          : 'Post New Internship',
      subtitle: 'Role details, skills, duration, and stipend',
      icon: Icons.add_business_outlined,
      color: const Color(0xFF2563EB),
      child: Column(
        children: [
          _buildTextField(
            _internTitleController,
            'Job Title',
            Icons.work_outline,
          ),
          _buildTextField(
            _internCompanyController,
            'Company',
            Icons.business_outlined,
          ),
          _buildTextField(
            _internLocationController,
            'Location',
            Icons.location_on_outlined,
          ),
          _buildTextField(
            _internDurationController,
            'Duration',
            Icons.schedule_outlined,
          ),
          _buildTextField(
            _internStipendController,
            'Stipend',
            Icons.currency_rupee_outlined,
          ),
          _buildTextField(
            _internSkillsController,
            'Required Skills',
            Icons.auto_awesome_outlined,
          ),
          _buildTextField(
            _internDescriptionController,
            'Description',
            Icons.notes_outlined,
            maxLines: 4,
          ),
          const SizedBox(height: 6),
          _formActions(
            color: const Color(0xFF2563EB),
            label: _editingId.isEmpty ? 'Post Internship' : 'Update Internship',
            onSubmit: () {
              _saveOpportunity('internships', {
                'title': _internTitleController.text.trim(),
                'company': _internCompanyController.text.trim(),
                'location': _internLocationController.text.trim(),
                'duration': _internDurationController.text.trim(),
                'stipend': _internStipendController.text.trim(),
                'skills': _internSkillsController.text
                    .trim()
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList(),
                'description': _internDescriptionController.text.trim(),
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWorkshopForm() {
    return _PanelCard(
      title: _editingCollection == 'workshops'
          ? 'Update Workshop'
          : 'Post New Workshop',
      subtitle: 'Session title, instructor, date, location, and details',
      icon: Icons.model_training_outlined,
      color: const Color(0xFF16A34A),
      child: Column(
        children: [
          _buildTextField(
            _workshopTitleController,
            'Workshop Title',
            Icons.school_outlined,
          ),
          _buildTextField(
            _workshopInstructorController,
            'Instructor Name',
            Icons.person_outline,
          ),
          _buildTextField(
            _workshopDateController,
            'Date & Time',
            Icons.event_outlined,
          ),
          _buildTextField(
            _workshopLocationController,
            'Location',
            Icons.location_on_outlined,
          ),
          _buildTextField(
            _workshopDescriptionController,
            'Description',
            Icons.notes_outlined,
            maxLines: 4,
          ),
          const SizedBox(height: 6),
          _formActions(
            color: const Color(0xFF16A34A),
            label: _editingId.isEmpty ? 'Post Workshop' : 'Update Workshop',
            onSubmit: () {
              _saveOpportunity('workshops', {
                'title': _workshopTitleController.text.trim(),
                'instructor': _workshopInstructorController.text.trim(),
                'date': _workshopDateController.text.trim(),
                'location': _workshopLocationController.text.trim(),
                'description': _workshopDescriptionController.text.trim(),
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _formActions({
    required Color color,
    required String label,
    required VoidCallback onSubmit,
  }) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: _isSaving ? null : onSubmit,
            icon: const Icon(Icons.rocket_launch_outlined),
            label: Text(_isSaving ? 'Saving...' : label),
            style: _primaryButtonStyle(color),
          ),
        ),
        if (_editingId.isNotEmpty) ...[
          const SizedBox(width: 10),
          IconButton(
            onPressed: _clearFormFields,
            icon: const Icon(Icons.close_rounded),
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFFF3F4F6),
              fixedSize: const Size(50, 50),
            ),
          ),
        ],
      ],
    );
  }

  ButtonStyle _primaryButtonStyle(Color color) {
    return FilledButton.styleFrom(
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: const Color(0xFFF9FAFB),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF111827), width: 1.4),
          ),
        ),
      ),
    );
  }

  Widget _buildOpportunitiesList(String collection) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection(collection)
          .where('recruiterId', isEqualTo: currentUser?.uid)
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(28),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return const _EmptyState(
            icon: Icons.post_add_outlined,
            title: 'No postings yet',
            subtitle: 'Your listings will appear here after you publish.',
          );
        }
        return Column(
          children: docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return _PostingCard(
              data: data,
              collection: collection,
              onEdit: () => _startEditing(collection, doc),
              onDelete: () => _deleteOpportunity(collection, doc.id),
            );
          }).toList(),
        );
      },
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onLogout,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onLogout;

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
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  subtitle,
                  style: const TextStyle(color: Color(0xFFD1D5DB)),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF111827),
              fixedSize: const Size(48, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TwoColumn extends StatelessWidget {
  const _TwoColumn({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 1050;
    if (!isWide) {
      return Column(children: [left, const SizedBox(height: 18), right]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 6, child: left),
        const SizedBox(width: 18),
        Expanded(flex: 5, child: right),
      ],
    );
  }
}

class _PostedPanel extends StatelessWidget {
  const _PostedPanel({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return _PanelCard(
      title: title,
      subtitle: subtitle,
      icon: Icons.view_list_outlined,
      color: const Color(0xFF111827),
      child: child,
    );
  }
}

class _PanelCard extends StatelessWidget {
  const _PanelCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF111827).withAlpha(14),
            blurRadius: 22,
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
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: color.withAlpha(24),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Color(0xFF6B7280)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _PostingCard extends StatelessWidget {
  const _PostingCard({
    required this.data,
    required this.collection,
    required this.onEdit,
    required this.onDelete,
  });

  final Map<String, dynamic> data;
  final String collection;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final color = switch (collection) {
      'workshops' => const Color(0xFF16A34A),
      'projects' => const Color(0xFF9333EA),
      'events' => const Color(0xFFF97316),
      _ => const Color(0xFF2563EB),
    };
    final title = data['title'] ?? 'Untitled';
    final subtitle =
        data['company'] ??
        data['instructor'] ??
        data['owner'] ??
        data['organizer'] ??
        'No organization';
    final location = data['location'] ?? data['venue'] ?? 'Remote';
    final icon = switch (collection) {
      'workshops' => Icons.school_outlined,
      'projects' => Icons.folder_open_outlined,
      'events' => Icons.event_outlined,
      _ => Icons.work_outline,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withAlpha(26)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withAlpha(24),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toString(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$subtitle / $location',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') onEdit();
              if (value == 'delete') onDelete();
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  const _ApplicationCard({required this.app});

  final Map<String, dynamic> app;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFEDE9FE),
            foregroundColor: Color(0xFF6D28D9),
            child: Icon(Icons.person_outline),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  app['studentName'] ?? 'Unknown Student',
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Applied for: ${app['opportunityTitle'] ?? 'Unknown'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          _StatusPill(label: app['status'] ?? 'pending'),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFDBEAFE),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF2563EB),
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 34),
      child: Center(
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF9CA3AF), size: 42),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.w900,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedIn extends StatelessWidget {
  const _AnimatedIn({required this.controller, required this.child});

  final AnimationController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: controller, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
            ),
        child: child,
      ),
    );
  }
}
