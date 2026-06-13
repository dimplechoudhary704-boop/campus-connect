import 'package:cloud_firestore/cloud_firestore.dart';

const List<String> eventBannerAssets = [
  'assets/event_banners/tech_fest.png',
  'assets/event_banners/hackathon.png',
  'assets/event_banners/career_fair.png',
  'assets/event_banners/startup_meet.png',
];

final List<Map<String, dynamic>> demoInternships = [
  {
    'title': 'Flutter Developer Intern',
    'company': 'PixelForge Labs',
    'location': 'Remote',
    'mode': 'Remote',
    'duration': '3 Months',
    'stipend': 'Rs 8,000/month',
    'skills': ['Flutter', 'Firebase', 'UI Design'],
    'tags': ['Flutter', 'Remote', 'Paid'],
    'description':
        'Build polished mobile and web features for a campus productivity product using Flutter and Firebase.',
    'applyUrl': 'https://example.com/apply/flutter-intern',
  },
  {
    'title': 'UI/UX Design Intern',
    'company': 'Campus Studio',
    'location': 'Hybrid',
    'mode': 'Hybrid',
    'duration': '2 Months',
    'stipend': 'Rs 5,000/month',
    'skills': ['Figma', 'Wireframes', 'Design Systems'],
    'tags': ['Design', 'Portfolio', 'Hybrid'],
    'description':
        'Create app screens, improve user flows, and prepare design assets for student-facing features.',
    'applyUrl': 'https://example.com/apply/uiux-intern',
  },
  {
    'title': 'Data Analyst Intern',
    'company': 'InsightBridge',
    'location': 'Bengaluru',
    'mode': 'On-site',
    'duration': '6 Weeks',
    'stipend': 'Rs 10,000/month',
    'skills': ['Excel', 'SQL', 'Dashboards'],
    'tags': ['Analytics', 'SQL', 'Reports'],
    'description':
        'Analyze student engagement data and create clean weekly dashboards for decision makers.',
    'applyUrl': 'https://example.com/apply/data-analyst',
  },
  {
    'title': 'Backend API Intern',
    'company': 'CloudNest Systems',
    'location': 'Pune',
    'mode': 'Hybrid',
    'duration': '10 Weeks',
    'stipend': 'Rs 9,000/month',
    'skills': ['Node.js', 'REST API', 'Firestore'],
    'tags': ['Backend', 'API', 'Hybrid'],
    'description':
        'Design small REST services, connect Firestore data, and document APIs for campus product workflows.',
    'applyUrl': 'https://example.com/apply/backend-api',
  },
  {
    'title': 'Content Marketing Intern',
    'company': 'Campus Buzz',
    'location': 'Remote',
    'mode': 'Remote',
    'duration': '2 Months',
    'stipend': 'Rs 4,000/month',
    'skills': ['Writing', 'Canva', 'Social Media'],
    'tags': ['Marketing', 'Content', 'Remote'],
    'description':
        'Create short campaigns, social posts, and event copy for student clubs and campus activities.',
    'applyUrl': 'https://example.com/apply/content-marketing',
  },
  {
    'title': 'QA Testing Intern',
    'company': 'AppSure Tech',
    'location': 'Delhi NCR',
    'mode': 'On-site',
    'duration': '8 Weeks',
    'stipend': 'Rs 6,000/month',
    'skills': ['Manual Testing', 'Bug Reports', 'Test Cases'],
    'tags': ['QA', 'Testing', 'Beginner Friendly'],
    'description':
        'Test mobile and web flows, report bugs clearly, and help improve release quality.',
    'applyUrl': 'https://example.com/apply/qa-testing',
  },
];

final List<Map<String, dynamic>> demoWorkshops = [
  {
    'title': 'Flutter Firebase Bootcamp',
    'instructor': 'Aarav Mehta',
    'organizer': 'Developer Student Club',
    'date': 'June 20, 2026, 11:00 AM',
    'location': 'Computer Lab 2',
    'seats': '60',
    'fee': 'Free',
    'tags': ['Flutter', 'Firebase', 'Hands-on'],
    'description':
        'A practical workshop covering authentication, Firestore, and responsive Flutter UI.',
    'registerUrl': 'https://example.com/register/flutter-firebase',
    'bannerUrl': 'assets/event_banners/tech_fest.png',
  },
  {
    'title': 'Resume and LinkedIn Sprint',
    'instructor': 'Neha Sharma',
    'organizer': 'Career Cell',
    'date': 'June 24, 2026, 2:00 PM',
    'location': 'Seminar Hall',
    'seats': '80',
    'fee': 'Free',
    'tags': ['Career', 'Resume', 'LinkedIn'],
    'description':
        'Improve your resume, LinkedIn profile, and internship pitch with live feedback.',
    'registerUrl': 'https://example.com/register/resume-sprint',
    'bannerUrl': 'assets/event_banners/career_fair.png',
  },
  {
    'title': 'GitHub for Beginners',
    'instructor': 'Kabir Rao',
    'organizer': 'Code Club',
    'date': 'June 28, 2026, 10:30 AM',
    'location': 'Lab 4',
    'seats': '50',
    'fee': 'Free',
    'tags': ['Git', 'GitHub', 'Open Source'],
    'description':
        'Learn repositories, commits, branches, pull requests, and how to publish your first project.',
    'registerUrl': 'https://example.com/register/github-basics',
    'bannerUrl': 'assets/event_banners/hackathon.png',
  },
  {
    'title': 'AI Tools for Students',
    'instructor': 'Isha Verma',
    'organizer': 'Innovation Club',
    'date': 'July 1, 2026, 1:00 PM',
    'location': 'Smart Classroom',
    'seats': '70',
    'fee': 'Free',
    'tags': ['AI', 'Productivity', 'Research'],
    'description':
        'Use AI tools responsibly for research, summaries, presentations, and project planning.',
    'registerUrl': 'https://example.com/register/ai-tools',
    'bannerUrl': 'assets/event_banners/startup_meet.png',
  },
  {
    'title': 'Portfolio Website Lab',
    'instructor': 'Riya Kapoor',
    'organizer': 'Design Circle',
    'date': 'July 7, 2026, 12:00 PM',
    'location': 'Design Studio',
    'seats': '45',
    'fee': 'Rs 99',
    'tags': ['Portfolio', 'Web', 'Design'],
    'description':
        'Build a one-page portfolio with projects, skills, achievements, and contact links.',
    'registerUrl': 'https://example.com/register/portfolio-lab',
    'bannerUrl': 'assets/event_banners/career_fair.png',
  },
  {
    'title': 'Interview Practice Arena',
    'instructor': 'Placement Team',
    'organizer': 'Career Cell',
    'date': 'July 10, 2026, 3:00 PM',
    'location': 'Seminar Hall B',
    'seats': '100',
    'fee': 'Free',
    'tags': ['Interview', 'Career', 'Mock'],
    'description':
        'Practice HR and technical interview questions with quick feedback from mentors.',
    'registerUrl': 'https://example.com/register/interview-arena',
    'bannerUrl': 'assets/event_banners/career_fair.png',
  },
];

final List<Map<String, dynamic>> demoProjects = [
  {
    'title': 'Campus Attendance App',
    'owner': 'Innovation Club',
    'category': 'Mobile App',
    'technology': 'Flutter, Firebase, QR',
    'timeline': '4 Weeks',
    'status': 'Open for team',
    'summary':
        'Build a QR-based attendance app with student profiles, session logs, and admin reports.',
    'description':
        'A campus-ready attendance system for events, classes, and workshops.',
    'tags': ['Flutter', 'Firebase', 'QR'],
    'applyUrl': 'https://example.com/projects/attendance',
    'repoUrl': 'https://github.com/example/campus-attendance',
    'imageUrl': 'assets/event_banners/hackathon.png',
  },
  {
    'title': 'College Marketplace',
    'owner': 'Entrepreneurship Cell',
    'category': 'Web Platform',
    'technology': 'Flutter Web, Firestore',
    'timeline': '6 Weeks',
    'status': 'Prototype',
    'summary':
        'Create a verified student marketplace for books, notes, devices, and project materials.',
    'description':
        'A safe buy-sell platform designed for students inside the campus community.',
    'tags': ['Marketplace', 'Flutter Web', 'Firestore'],
    'applyUrl': 'https://example.com/projects/marketplace',
    'repoUrl': 'https://github.com/example/campus-marketplace',
    'imageUrl': 'assets/event_banners/startup_meet.png',
  },
  {
    'title': 'Event Booking System',
    'owner': 'Student Council',
    'category': 'Web App',
    'technology': 'Flutter Web, Firebase Auth',
    'timeline': '5 Weeks',
    'status': 'Open for team',
    'summary':
        'Create an event listing and booking flow with seats, confirmations, and admin controls.',
    'description':
        'A streamlined booking system for campus workshops, talks, and competitions.',
    'tags': ['Booking', 'Firebase', 'Events'],
    'applyUrl': 'https://example.com/projects/event-booking',
    'repoUrl': 'https://github.com/example/event-booking',
    'imageUrl': 'assets/event_banners/tech_fest.png',
  },
  {
    'title': 'Smart Notes Organizer',
    'owner': 'Academic Club',
    'category': 'Productivity',
    'technology': 'Flutter, Firestore',
    'timeline': '3 Weeks',
    'status': 'Prototype',
    'summary':
        'Organize notes by subject, semester, tags, and quick search for students.',
    'description':
        'A clean note hub for sharing and finding study material inside campus.',
    'tags': ['Notes', 'Search', 'Students'],
    'applyUrl': 'https://example.com/projects/notes-organizer',
    'repoUrl': 'https://github.com/example/smart-notes',
    'imageUrl': 'assets/event_banners/startup_meet.png',
  },
  {
    'title': 'Hostel Helpdesk Portal',
    'owner': 'Campus Services',
    'category': 'Operations',
    'technology': 'Flutter Web, Cloud Firestore',
    'timeline': '6 Weeks',
    'status': 'Planning',
    'summary':
        'Track hostel complaints, maintenance requests, priority, and resolution status.',
    'description':
        'A simple service portal to make hostel maintenance requests visible and trackable.',
    'tags': ['Helpdesk', 'Operations', 'Firestore'],
    'applyUrl': 'https://example.com/projects/hostel-helpdesk',
    'repoUrl': 'https://github.com/example/hostel-helpdesk',
    'imageUrl': 'assets/event_banners/career_fair.png',
  },
  {
    'title': 'Club Discovery Platform',
    'owner': 'Cultural Committee',
    'category': 'Community',
    'technology': 'Flutter, Firebase',
    'timeline': '4 Weeks',
    'status': 'Open',
    'summary':
        'Help students discover clubs, upcoming activities, coordinators, and joining forms.',
    'description':
        'A campus community platform for club profiles, updates, and membership interest.',
    'tags': ['Clubs', 'Community', 'Discovery'],
    'applyUrl': 'https://example.com/projects/club-discovery',
    'repoUrl': 'https://github.com/example/club-discovery',
    'imageUrl': 'assets/event_banners/hackathon.png',
  },
];

final List<Map<String, dynamic>> demoEvents = [
  {
    'title': 'Campus Tech Fest 2026',
    'organizer': 'Tech Society',
    'date': 'July 5, 2026',
    'venue': 'Main Auditorium',
    'location': 'Main Auditorium',
    'type': 'Festival',
    'price': 'Free',
    'description':
        'A full-day technology festival with demos, competitions, speaker sessions, and networking.',
    'perks': ['Certificates', 'Swag', 'Networking'],
    'tags': ['Tech', 'Competition', 'Campus'],
    'registerUrl': 'https://example.com/events/tech-fest',
    'bannerUrl': 'assets/event_banners/tech_fest.png',
  },
  {
    'title': '48 Hour Hackathon',
    'organizer': 'Code Club',
    'date': 'July 18-20, 2026',
    'venue': 'Innovation Lab',
    'location': 'Innovation Lab',
    'type': 'Hackathon',
    'price': 'Free',
    'description':
        'Team up, build a working prototype, pitch your idea, and compete for prizes.',
    'perks': ['Mentorship', 'Prizes', 'Certificates'],
    'tags': ['Hackathon', 'Build', 'Team'],
    'registerUrl': 'https://example.com/events/hackathon',
    'bannerUrl': 'assets/event_banners/hackathon.png',
  },
  {
    'title': 'Career Fair and Internship Expo',
    'organizer': 'Training and Placement Cell',
    'date': 'August 2, 2026',
    'venue': 'Sports Complex',
    'location': 'Sports Complex',
    'type': 'Career Fair',
    'price': 'Free',
    'description':
        'Meet recruiters, explore internships, and attend short interview-prep sessions.',
    'perks': ['Recruiter Meetups', 'Resume Review', 'Shortlists'],
    'tags': ['Career', 'Internship', 'Recruiters'],
    'registerUrl': 'https://example.com/events/career-fair',
    'bannerUrl': 'assets/event_banners/career_fair.png',
  },
  {
    'title': 'Startup Meetup Night',
    'organizer': 'Entrepreneurship Cell',
    'date': 'August 12, 2026',
    'venue': 'Incubation Center',
    'location': 'Incubation Center',
    'type': 'Networking',
    'price': 'Free',
    'description':
        'Meet founders, discuss startup ideas, and learn how student projects become products.',
    'perks': ['Networking', 'Founder Talks', 'Pitch Tips'],
    'tags': ['Startup', 'Networking', 'Pitch'],
    'registerUrl': 'https://example.com/events/startup-meet',
    'bannerUrl': 'assets/event_banners/startup_meet.png',
  },
  {
    'title': 'Design Jam Challenge',
    'organizer': 'Design Circle',
    'date': 'August 20, 2026',
    'venue': 'Design Studio',
    'location': 'Design Studio',
    'type': 'Competition',
    'price': 'Free',
    'description':
        'Solve a real campus UX problem, create a prototype, and present your design in teams.',
    'perks': ['Certificates', 'Mentor Review', 'Portfolio Case Study'],
    'tags': ['Design', 'UX', 'Competition'],
    'registerUrl': 'https://example.com/events/design-jam',
    'bannerUrl': 'assets/event_banners/tech_fest.png',
  },
  {
    'title': 'Alumni Career Talk',
    'organizer': 'Alumni Cell',
    'date': 'September 3, 2026',
    'venue': 'Online',
    'location': 'Online',
    'type': 'Webinar',
    'price': 'Free',
    'description':
        'Alumni share career paths, first-job advice, internship strategy, and portfolio tips.',
    'perks': ['Q&A', 'Career Guidance', 'Networking'],
    'tags': ['Alumni', 'Career', 'Webinar'],
    'registerUrl': 'https://example.com/events/alumni-talk',
    'bannerUrl': 'assets/event_banners/career_fair.png',
  },
];

Future<void> seedDemoCampusData({
  String? recruiterId,
  String? recruiterEmail,
}) async {
  final firestore = FirebaseFirestore.instance;
  final batch = firestore.batch();

  void addDocs(String collection, List<Map<String, dynamic>> docs) {
    for (final item in docs) {
      final ref = firestore.collection(collection).doc();
      batch.set(ref, {
        ...item,
        ...?(recruiterId == null ? null : {'recruiterId': recruiterId}),
        ...?(recruiterEmail == null ? null : {'recruiterEmail': recruiterEmail}),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'isDemo': true,
      });
    }
  }

  addDocs('internships', demoInternships);
  addDocs('workshops', demoWorkshops);
  addDocs('projects', demoProjects);
  addDocs('events', demoEvents);

  await batch.commit();
}
