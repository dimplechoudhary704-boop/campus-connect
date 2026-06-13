import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'demo_data.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  static const _sections = [
    'Dashboard',
    'Internships',
    'Workshops',
    'Projects',
    'Events',
    'Users',
    'Applications',
    'Analytics',
    'Settings',
  ];

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _selectedSection = 0;
  String _editingCollection = '';
  String _editingId = '';

  final _internTitleController = TextEditingController();
  final _internCompanyController = TextEditingController();
  final _internLocationController = TextEditingController();
  final _internModeController = TextEditingController();
  final _internDurationController = TextEditingController();
  final _internStipendController = TextEditingController();
  final _internSkillsController = TextEditingController();
  final _internDescriptionController = TextEditingController();
  final _internApplyUrlController = TextEditingController();
  final _internLogoUrlController = TextEditingController();
  final _internBannerUrlController = TextEditingController();

  final _workshopTitleController = TextEditingController();
  final _workshopInstructorController = TextEditingController();
  final _workshopDateController = TextEditingController();
  final _workshopLocationController = TextEditingController();
  final _workshopSeatsController = TextEditingController();
  final _workshopFeeController = TextEditingController();
  final _workshopDescriptionController = TextEditingController();
  final _workshopRegisterUrlController = TextEditingController();
  final _workshopBannerUrlController = TextEditingController();
  final _workshopTagsController = TextEditingController();

  final _projectTitleController = TextEditingController();
  final _projectOwnerController = TextEditingController();
  final _projectCategoryController = TextEditingController();
  final _projectTechController = TextEditingController();
  final _projectTimelineController = TextEditingController();
  final _projectStatusController = TextEditingController();
  final _projectSummaryController = TextEditingController();
  final _projectApplyUrlController = TextEditingController();
  final _projectRepoUrlController = TextEditingController();
  final _projectImageUrlController = TextEditingController();

  final _eventTitleController = TextEditingController();
  final _eventOrganizerController = TextEditingController();
  final _eventDateController = TextEditingController();
  final _eventVenueController = TextEditingController();
  final _eventTypeController = TextEditingController();
  final _eventPriceController = TextEditingController();
  final _eventDescriptionController = TextEditingController();
  final _eventRegisterUrlController = TextEditingController();
  final _eventBannerUrlController = TextEditingController();
  final _eventPerksController = TextEditingController();

  bool _isSaving = false;

  Future<void> _seedDemoData() async {
    setState(() => _isSaving = true);
    try {
      await seedDemoCampusData(recruiterEmail: 'tk123456@gmail.com');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Demo internships, workshops, projects, and events added.'),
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

  @override
  void dispose() {
    _internTitleController.dispose();
    _internCompanyController.dispose();
    _internLocationController.dispose();
    _internModeController.dispose();
    _internDurationController.dispose();
    _internStipendController.dispose();
    _internSkillsController.dispose();
    _internDescriptionController.dispose();
    _internApplyUrlController.dispose();
    _internLogoUrlController.dispose();
    _internBannerUrlController.dispose();

    _workshopTitleController.dispose();
    _workshopInstructorController.dispose();
    _workshopDateController.dispose();
    _workshopLocationController.dispose();
    _workshopSeatsController.dispose();
    _workshopFeeController.dispose();
    _workshopDescriptionController.dispose();
    _workshopRegisterUrlController.dispose();
    _workshopBannerUrlController.dispose();
    _workshopTagsController.dispose();

    _projectTitleController.dispose();
    _projectOwnerController.dispose();
    _projectCategoryController.dispose();
    _projectTechController.dispose();
    _projectTimelineController.dispose();
    _projectStatusController.dispose();
    _projectSummaryController.dispose();
    _projectApplyUrlController.dispose();
    _projectRepoUrlController.dispose();
    _projectImageUrlController.dispose();

    _eventTitleController.dispose();
    _eventOrganizerController.dispose();
    _eventDateController.dispose();
    _eventVenueController.dispose();
    _eventTypeController.dispose();
    _eventPriceController.dispose();
    _eventDescriptionController.dispose();
    _eventRegisterUrlController.dispose();
    _eventBannerUrlController.dispose();
    _eventPerksController.dispose();

    super.dispose();
  }

  Future<void> _saveDocument(
    String collection,
    Map<String, dynamic> data,
  ) async {
    setState(() {
      _isSaving = true;
    });

    final document = _editingCollection == collection && _editingId.isNotEmpty
        ? FirebaseFirestore.instance.collection(collection).doc(_editingId)
        : FirebaseFirestore.instance.collection(collection).doc();

    final payload = {...data, 'updatedAt': FieldValue.serverTimestamp()};

    if (_editingId.isEmpty) {
      payload['createdAt'] = FieldValue.serverTimestamp();
    }

    await document.set(payload, SetOptions(merge: true));
    if (!mounted) return;
    _clearFormFields();

    setState(() {
      _isSaving = false;
      _editingId = '';
      _editingCollection = '';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved to $collection successfully')),
    );
  }

  void _clearFormFields() {
    _internTitleController.clear();
    _internCompanyController.clear();
    _internLocationController.clear();
    _internModeController.clear();
    _internDurationController.clear();
    _internStipendController.clear();
    _internSkillsController.clear();
    _internDescriptionController.clear();
    _internApplyUrlController.clear();
    _internLogoUrlController.clear();
    _internBannerUrlController.clear();

    _workshopTitleController.clear();
    _workshopInstructorController.clear();
    _workshopDateController.clear();
    _workshopLocationController.clear();
    _workshopSeatsController.clear();
    _workshopFeeController.clear();
    _workshopDescriptionController.clear();
    _workshopRegisterUrlController.clear();
    _workshopBannerUrlController.clear();
    _workshopTagsController.clear();

    _projectTitleController.clear();
    _projectOwnerController.clear();
    _projectCategoryController.clear();
    _projectTechController.clear();
    _projectTimelineController.clear();
    _projectStatusController.clear();
    _projectSummaryController.clear();
    _projectApplyUrlController.clear();
    _projectRepoUrlController.clear();
    _projectImageUrlController.clear();

    _eventTitleController.clear();
    _eventOrganizerController.clear();
    _eventDateController.clear();
    _eventVenueController.clear();
    _eventTypeController.clear();
    _eventPriceController.clear();
    _eventDescriptionController.clear();
    _eventRegisterUrlController.clear();
    _eventBannerUrlController.clear();
    _eventPerksController.clear();
  }

  void _startEditing(String collection, QueryDocumentSnapshot doc) {
    setState(() {
      _editingCollection = collection;
      _editingId = doc.id;
    });

    final data = doc.data() as Map<String, dynamic>;

    if (collection == 'internships') {
      _internTitleController.text = data['title'] ?? '';
      _internCompanyController.text = data['company'] ?? '';
      _internLocationController.text = data['location'] ?? '';
      _internModeController.text = data['mode'] ?? '';
      _internDurationController.text = data['duration'] ?? '';
      _internStipendController.text = data['stipend'] ?? '';
      _internSkillsController.text =
          (data['skills'] as List<dynamic>?)?.join(', ') ?? '';
      _internDescriptionController.text = data['description'] ?? '';
      _internApplyUrlController.text = data['applyUrl'] ?? '';
      _internLogoUrlController.text = data['logoUrl'] ?? '';
      _internBannerUrlController.text = data['bannerUrl'] ?? '';
    } else if (collection == 'workshops') {
      _workshopTitleController.text = data['title'] ?? '';
      _workshopInstructorController.text = data['instructor'] ?? '';
      _workshopDateController.text = data['date'] ?? '';
      _workshopLocationController.text = data['location'] ?? '';
      _workshopSeatsController.text = data['seats']?.toString() ?? '';
      _workshopFeeController.text = data['fee']?.toString() ?? '';
      _workshopDescriptionController.text = data['description'] ?? '';
      _workshopRegisterUrlController.text = data['registerUrl'] ?? '';
      _workshopBannerUrlController.text = data['bannerUrl'] ?? '';
      _workshopTagsController.text =
          (data['tags'] as List<dynamic>?)?.join(', ') ?? '';
    } else if (collection == 'projects') {
      _projectTitleController.text = data['title'] ?? '';
      _projectOwnerController.text = data['owner'] ?? '';
      _projectCategoryController.text = data['category'] ?? '';
      _projectTechController.text = data['technology'] ?? '';
      _projectTimelineController.text = data['timeline'] ?? '';
      _projectStatusController.text = data['status'] ?? '';
      _projectSummaryController.text = data['summary'] ?? '';
      _projectApplyUrlController.text = data['applyUrl'] ?? '';
      _projectRepoUrlController.text = data['repoUrl'] ?? '';
      _projectImageUrlController.text = data['imageUrl'] ?? '';
    } else if (collection == 'events') {
      _eventTitleController.text = data['title'] ?? '';
      _eventOrganizerController.text = data['organizer'] ?? '';
      _eventDateController.text = data['date'] ?? '';
      _eventVenueController.text = data['venue'] ?? '';
      _eventTypeController.text = data['type'] ?? '';
      _eventPriceController.text = data['price']?.toString() ?? '';
      _eventDescriptionController.text = data['description'] ?? '';
      _eventRegisterUrlController.text = data['registerUrl'] ?? '';
      _eventBannerUrlController.text = data['bannerUrl'] ?? '';
      _eventPerksController.text =
          (data['perks'] as List<dynamic>?)?.join(', ') ?? '';
    }
  }

  Future<void> _deleteDocument(String collection, String documentId) async {
    await FirebaseFirestore.instance
        .collection(collection)
        .doc(documentId)
        .delete();
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Deleted item from $collection')));
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 980;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Row(
        children: [
          if (isWide) _buildNavigationPane(),
          Expanded(child: _buildSectionContent()),
        ],
      ),
      bottomNavigationBar: isWide ? null : _buildBottomNavigation(),
    );
  }

  Widget _buildNavigationPane() {
    return Container(
      width: 112,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 18),
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.admin_panel_settings_rounded,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ListView.builder(
              itemCount: AdminScreen._sections.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedSection == index;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => setState(() => _selectedSection = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 68,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF111827)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _getSectionIcon(index),
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF6B7280),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _shortSectionLabel(index),
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF6B7280),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final visible = [0, 1, 2, 3, 4];
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
      color: Colors.white,
      child: Row(
        children: visible.map((index) {
          final selected = _selectedSection == index;
          return Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => setState(() => _selectedSection = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 54,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFF111827)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _getSectionIcon(index),
                  color: selected ? Colors.white : const Color(0xFF6B7280),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _shortSectionLabel(int index) {
    switch (index) {
      case 0:
        return 'Home';
      case 1:
        return 'Intern';
      case 2:
        return 'Learn';
      case 3:
        return 'Project';
      case 4:
        return 'Event';
      case 5:
        return 'Users';
      case 6:
        return 'Apps';
      case 7:
        return 'Stats';
      default:
        return 'More';
    }
  }

  IconData _getSectionIcon(int index) {
    switch (index) {
      case 0:
        return Icons.dashboard;
      case 1:
        return Icons.school;
      case 2:
        return Icons.workspace_premium;
      case 3:
        return Icons.folder_open;
      case 4:
        return Icons.event;
      case 5:
        return Icons.people;
      case 6:
        return Icons.description;
      case 7:
        return Icons.insights;
      case 8:
      default:
        return Icons.settings;
    }
  }

  Widget _buildSectionContent() {
    final title = AdminScreen._sections[_selectedSection];
    final child = switch (_selectedSection) {
      0 => _buildDashboard(),
      1 => _buildInternshipsSection(),
      2 => _buildWorkshopsSection(),
      3 => _buildProjectsSection(),
      4 => _buildEventsSection(),
      5 => _buildUsersSection(),
      6 => _buildApplicationsSection(),
      7 => _buildAnalyticsSection(),
      _ => _buildSettingsSection(),
    };
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          _buildAdminHero(title),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _buildAdminHero(String title) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF101828), Color(0xFF334155), Color(0xFF6D28D9)],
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
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(34),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withAlpha(46)),
            ),
            child: Icon(_getSectionIcon(_selectedSection), color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title == 'Dashboard' ? 'Campus Admin' : title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Manage opportunities, users, applications, analytics, and platform controls.',
                  style: TextStyle(color: Color(0xFFD1D5DB)),
                ),
              ],
            ),
          ),
          _HeaderPill(label: 'Live', icon: Icons.bolt_rounded),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildMetricCard('Internships', 'internships'),
              _buildMetricCard('Workshops', 'workshops'),
              _buildMetricCard('Projects', 'projects'),
              _buildMetricCard('Events', 'events'),
              _buildMetricCard('Users', 'users'),
              _buildMetricCard('Applications', 'applications'),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Recent Internship Postings',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          _PanelCard(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('internships')
                  .orderBy('createdAt', descending: true)
                  .limit(4)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text('No internships posted yet.'),
                  );
                }
                return Column(
                  children: docs.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return _AdminListTile(
                      icon: Icons.work_outline,
                      color: const Color(0xFF2563EB),
                      title: data['title'] ?? 'Untitled',
                      subtitle: data['company'] ?? 'No company',
                      trailing: data['location'] ?? '',
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String collection) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection(collection).snapshots(),
      builder: (context, snapshot) {
        final count = snapshot.hasData ? snapshot.data!.docs.length : 0;
        return Container(
          width: 220,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF111827).withAlpha(14),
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
                      color: const Color(0xFF111827).withAlpha(18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _collectionIcon(collection),
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.trending_up_rounded,
                    color: Color(0xFF16A34A),
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _collectionIcon(String collection) {
    switch (collection) {
      case 'internships':
        return Icons.work_outline;
      case 'workshops':
        return Icons.school_outlined;
      case 'projects':
        return Icons.code_rounded;
      case 'events':
        return Icons.event_outlined;
      case 'users':
        return Icons.people_outline;
      default:
        return Icons.assignment_outlined;
    }
  }

  Widget _buildInternshipsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Internships',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Create or update internship listings and manage existing records.',
                ),
                const SizedBox(height: 24),
                _buildSectionForm(
                  title: _editingCollection == 'internships'
                      ? 'Update Internship'
                      : 'New Internship',
                  fields: [
                    _buildTextField(
                      _internTitleController,
                      'Title',
                      'AI Product Design Intern',
                    ),
                    _buildTextField(
                      _internCompanyController,
                      'Company',
                      'Acme Labs',
                    ),
                    _buildTextField(
                      _internLocationController,
                      'Location',
                      'Remote / Mumbai',
                    ),
                    _buildTextField(
                      _internModeController,
                      'Mode',
                      'Work from home / Onsite',
                    ),
                    _buildTextField(
                      _internDurationController,
                      'Duration',
                      '6 weeks',
                    ),
                    _buildTextField(
                      _internStipendController,
                      'Stipend',
                      'INR 12,000',
                    ),
                    _buildTextField(
                      _internSkillsController,
                      'Skills',
                      'Figma, UX, Prototyping',
                    ),
                    _buildTextField(
                      _internDescriptionController,
                      'Description',
                      'Brief summary of internship role',
                    ),
                    _buildTextField(
                      _internApplyUrlController,
                      'Apply URL',
                      'https://apply.example.com',
                    ),
                    _buildTextField(
                      _internLogoUrlController,
                      'Company Logo URL',
                      'https://...',
                    ),
                    _buildTextField(
                      _internBannerUrlController,
                      'Banner Image URL',
                      'https://...',
                    ),
                  ],
                  onSave: () {
                    _saveDocument('internships', {
                      'title': _internTitleController.text.trim(),
                      'company': _internCompanyController.text.trim(),
                      'location': _internLocationController.text.trim(),
                      'mode': _internModeController.text.trim(),
                      'duration': _internDurationController.text.trim(),
                      'stipend': _internStipendController.text.trim(),
                      'skills': _internSkillsController.text
                          .trim()
                          .split(',')
                          .map((e) => e.trim())
                          .where((e) => e.isNotEmpty)
                          .toList(),
                      'description': _internDescriptionController.text.trim(),
                      'applyUrl': _internApplyUrlController.text.trim(),
                      'logoUrl': _internLogoUrlController.text.trim(),
                      'bannerUrl': _internBannerUrlController.text.trim(),
                    });
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 320,
                  child: _buildCollectionList('internships'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWorkshopsSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Workshops',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Create and manage workshops with scheduling, registration, and resource details.',
          ),
          const SizedBox(height: 24),
          _buildSectionForm(
            title: _editingCollection == 'workshops'
                ? 'Update Workshop'
                : 'New Workshop',
            fields: [
              _buildTextField(
                _workshopTitleController,
                'Title',
                'Flutter UI Workshop',
              ),
              _buildTextField(
                _workshopInstructorController,
                'Instructor',
                'Sakshi Jain',
              ),
              _buildTextField(_workshopDateController, 'Date', 'May 28, 2026'),
              _buildTextField(
                _workshopLocationController,
                'Location',
                'Hybrid / Bangalore',
              ),
              _buildTextField(_workshopSeatsController, 'Seats', '30'),
              _buildTextField(_workshopFeeController, 'Fee', 'Free / Paid'),
              _buildTextField(
                _workshopDescriptionController,
                'Description',
                'Key workshop benefits',
              ),
              _buildTextField(
                _workshopRegisterUrlController,
                'Registration URL',
                'https://register.example.com',
              ),
              _buildTextField(
                _workshopBannerUrlController,
                'Banner Image URL',
                'https://...',
              ),
              _buildTextField(
                _workshopTagsController,
                'Tags',
                'Design, Mobile, Web',
              ),
            ],
            onSave: () {
              _saveDocument('workshops', {
                'title': _workshopTitleController.text.trim(),
                'instructor': _workshopInstructorController.text.trim(),
                'date': _workshopDateController.text.trim(),
                'location': _workshopLocationController.text.trim(),
                'seats':
                    int.tryParse(_workshopSeatsController.text.trim()) ?? 0,
                'fee': _workshopFeeController.text.trim(),
                'description': _workshopDescriptionController.text.trim(),
                'registerUrl': _workshopRegisterUrlController.text.trim(),
                'bannerUrl': _workshopBannerUrlController.text.trim(),
                'tags': _workshopTagsController.text
                    .trim()
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList(),
              });
            },
          ),
          const SizedBox(height: 24),
          SizedBox(height: 320, child: _buildCollectionList('workshops')),
        ],
      ),
    );
  }

  Widget _buildProjectsSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Projects',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Publish projects, track status, and maintain associated resources.',
          ),
          const SizedBox(height: 24),
          _buildSectionForm(
            title: _editingCollection == 'projects'
                ? 'Update Project'
                : 'New Project',
            fields: [
              _buildTextField(
                _projectTitleController,
                'Title',
                'Campus Connect App',
              ),
              _buildTextField(_projectOwnerController, 'Owner', 'Product Team'),
              _buildTextField(
                _projectCategoryController,
                'Category',
                'Mobile App',
              ),
              _buildTextField(
                _projectTechController,
                'Technology',
                'Flutter, Firebase',
              ),
              _buildTextField(
                _projectTimelineController,
                'Timeline',
                'May - July 2026',
              ),
              _buildTextField(
                _projectStatusController,
                'Status',
                'In Progress / Completed',
              ),
              _buildTextField(
                _projectSummaryController,
                'Summary',
                'Project summary or objective',
              ),
              _buildTextField(
                _projectApplyUrlController,
                'Apply URL',
                'https://...',
              ),
              _buildTextField(
                _projectRepoUrlController,
                'Repository URL',
                'https://github.com/...',
              ),
              _buildTextField(
                _projectImageUrlController,
                'Image URL',
                'https://...',
              ),
            ],
            onSave: () {
              _saveDocument('projects', {
                'title': _projectTitleController.text.trim(),
                'owner': _projectOwnerController.text.trim(),
                'category': _projectCategoryController.text.trim(),
                'technology': _projectTechController.text.trim(),
                'timeline': _projectTimelineController.text.trim(),
                'status': _projectStatusController.text.trim(),
                'summary': _projectSummaryController.text.trim(),
                'applyUrl': _projectApplyUrlController.text.trim(),
                'repoUrl': _projectRepoUrlController.text.trim(),
                'imageUrl': _projectImageUrlController.text.trim(),
              });
            },
          ),
          const SizedBox(height: 24),
          SizedBox(height: 320, child: _buildCollectionList('projects')),
        ],
      ),
    );
  }

  Widget _buildEventsSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Events',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Create event experiences and publish details for attendees.',
          ),
          const SizedBox(height: 24),
          _buildSectionForm(
            title: _editingCollection == 'events'
                ? 'Update Event'
                : 'New Event',
            fields: [
              _buildTextField(
                _eventTitleController,
                'Title',
                'Campus Career Fair',
              ),
              _buildTextField(
                _eventOrganizerController,
                'Organizer',
                'Student Council',
              ),
              _buildTextField(_eventDateController, 'Date', 'June 15, 2026'),
              _buildTextField(
                _eventVenueController,
                'Venue',
                'Auditorium / Online',
              ),
              _buildTextField(
                _eventTypeController,
                'Type',
                'Conference / Webinar',
              ),
              _buildTextField(_eventPriceController, 'Price', 'Free / Paid'),
              _buildTextField(
                _eventDescriptionController,
                'Description',
                'Event details and agenda',
              ),
              _buildTextField(
                _eventRegisterUrlController,
                'Register URL',
                'https://...',
              ),
              _buildTextField(
                _eventBannerUrlController,
                'Local Banner Asset',
                'assets/event_banners/tech_fest.png',
              ),
              _buildTextField(
                _eventPerksController,
                'Perks',
                'Swag, certificates, networking',
              ),
            ],
            onSave: () {
              _saveDocument('events', {
                'title': _eventTitleController.text.trim(),
                'organizer': _eventOrganizerController.text.trim(),
                'date': _eventDateController.text.trim(),
                'venue': _eventVenueController.text.trim(),
                'type': _eventTypeController.text.trim(),
                'price': _eventPriceController.text.trim(),
                'description': _eventDescriptionController.text.trim(),
                'registerUrl': _eventRegisterUrlController.text.trim(),
                'bannerUrl': _eventBannerUrlController.text.trim(),
                'perks': _eventPerksController.text
                    .trim()
                    .split(',')
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList(),
              });
            },
          ),
          const SizedBox(height: 24),
          SizedBox(height: 320, child: _buildCollectionList('events')),
        ],
      ),
    );
  }

  Widget _buildUsersSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Users',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Review registered users and manage roles.'),
          const SizedBox(height: 24),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const Center(child: Text('No users found.'));
                }
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    return Card(
                      child: ListTile(
                        title: Text(data['name'] ?? 'Unknown'),
                        subtitle: Text(data['email'] ?? ''),
                        trailing: Text(
                          data['role']?.toString().toUpperCase() ?? 'USER',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationsSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Applications',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Monitor internship and workshop applications in one place.',
          ),
          const SizedBox(height: 24),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('applications')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const Center(
                    child: Text('No applications submitted yet.'),
                  );
                }
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    return Card(
                      child: ListTile(
                        title: Text(
                          data['applicantName'] ?? data['email'] ?? 'Applicant',
                        ),
                        subtitle: Text(
                          data['position'] ??
                              data['opportunity'] ??
                              'Application details',
                        ),
                        trailing: Text(data['status'] ?? 'pending'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Analytics',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Quick insights across content, users, and engagement.'),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildStatCard('Total Internships', 'internships'),
              _buildStatCard('Total Workshops', 'workshops'),
              _buildStatCard('Total Projects', 'projects'),
              _buildStatCard('Total Events', 'events'),
              _buildStatCard('Active Users', 'users'),
              _buildStatCard('Applications', 'applications'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Administrative actions and panel controls.'),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.sync),
              title: const Text('Refresh Admin Data'),
              subtitle: const Text('Reload Firestore snapshots and metrics.'),
              onTap: () => setState(() {}),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.dataset_outlined),
              title: const Text('Add Demo Campus Data'),
              subtitle: const Text(
                'Seed internships, workshops, projects, and events directly into Firebase.',
              ),
              trailing: FilledButton(
                onPressed: _isSaving ? null : _seedDemoData,
                child: Text(_isSaving ? 'Adding...' : 'Add Data'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Exit Admin Panel'),
              subtitle: const Text(
                'Return to the normal app experience and require re-login.',
              ),
              onTap: () => Navigator.of(context).maybePop(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String collection) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection(collection).snapshots(),
      builder: (context, snapshot) {
        final count = snapshot.hasData ? snapshot.data!.docs.length : 0;
        return Container(
          width: 220,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(13),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 12),
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionForm({
    required String title,
    required List<Widget> fields,
    required VoidCallback onSave,
  }) {
    return _PanelCard(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6D28D9).withAlpha(24),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.edit_note_rounded,
                    color: Color(0xFF6D28D9),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ...fields,
            const SizedBox(height: 18),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: _isSaving ? null : onSave,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_editingId.isEmpty ? 'Save' : 'Update'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF111827),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                if (_editingId.isNotEmpty)
                  OutlinedButton(
                    onPressed: _clearFormFields,
                    child: const Text('Clear'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String hint,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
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

  Widget _buildCollectionList(String collection) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection(collection)
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return const Center(child: Text('No records found.'));
        }
        return ListView.builder(
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data() as Map<String, dynamic>;
            final title = data['title'] ?? data['name'] ?? 'Item';
            final subtitle =
                data['company'] ?? data['location'] ?? data['email'] ?? '';
            return _AdminListTile(
              icon: _collectionIcon(collection),
              color: const Color(0xFF6D28D9),
              title: title.toString(),
              subtitle: subtitle.toString(),
              trailingWidget: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _startEditing(collection, doc);
                    setState(() {
                      _selectedSection = _getSectionIndexByCollection(
                        collection,
                      );
                    });
                  } else if (value == 'delete') {
                    _deleteDocument(collection, doc.id);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit')),
                  const PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
            );
          },
        );
      },
    );
  }

  int _getSectionIndexByCollection(String collection) {
    switch (collection) {
      case 'internships':
        return 1;
      case 'workshops':
        return 2;
      case 'projects':
        return 3;
      case 'events':
        return 4;
      default:
        return 0;
    }
  }
}

class _PanelCard extends StatelessWidget {
  const _PanelCard({required this.child});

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
      child: child,
    );
  }
}

class _AdminListTile extends StatelessWidget {
  const _AdminListTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    this.trailing = '',
    this.trailingWidget,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String trailing;
  final Widget? trailingWidget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withAlpha(28)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withAlpha(24),
              borderRadius: BorderRadius.circular(14),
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          if (trailingWidget != null)
            trailingWidget!
          else if (trailing.isNotEmpty)
            Text(
              trailing,
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }
}

class _HeaderPill extends StatelessWidget {
  const _HeaderPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(34),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withAlpha(42)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
