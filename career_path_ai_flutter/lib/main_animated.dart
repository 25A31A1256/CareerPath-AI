import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart' as pdf;
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';

import 'client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeClient();

  runApp(const CareerPathApp());
}

// ============================================================
// CAREER INFORMATION
// ============================================================

class CareerInfo {
  final String title;
  final String description;
  final String salary;
  final String demand;
  final List<String> skills;

  const CareerInfo({
    required this.title,
    required this.description,
    required this.salary,
    required this.demand,
    required this.skills,
  });
}

const List<CareerInfo> careerCatalogue = [
  CareerInfo(
    title: 'Software Developer',
    description:
        'Design, develop, test and maintain software applications.',
    salary: '₹3–12 LPA',
    demand: 'High',
    skills: [
      'Programming',
      'Data Structures',
      'Algorithms',
      'OOP',
      'SQL',
      'Git',
      'Problem Solving',
    ],
  ),
  CareerInfo(
    title: 'Data Analyst',
    description:
        'Analyze data and create reports to support business decisions.',
    salary: '₹3–10 LPA',
    demand: 'High',
    skills: [
      'Python',
      'SQL',
      'Excel',
      'Power BI',
      'Statistics',
      'Data Visualization',
    ],
  ),
  CareerInfo(
    title: 'AI / ML Engineer',
    description:
        'Build intelligent applications using artificial intelligence.',
    salary: '₹5–18 LPA',
    demand: 'Very High',
    skills: [
      'Python',
      'Machine Learning',
      'Deep Learning',
      'Statistics',
      'TensorFlow',
      'Data Science',
    ],
  ),
  CareerInfo(
    title: 'Cybersecurity Analyst',
    description:
        'Protect systems, networks and information from cyber threats.',
    salary: '₹3–12 LPA',
    demand: 'High',
    skills: [
      'Networking',
      'Linux',
      'Cybersecurity',
      'Ethical Hacking',
      'Python',
      'Security Tools',
    ],
  ),
  CareerInfo(
    title: 'UI/UX Designer',
    description:
        'Create attractive and user-friendly digital experiences.',
    salary: '₹3–10 LPA',
    demand: 'High',
    skills: [
      'Figma',
      'Wireframing',
      'Prototyping',
      'User Research',
      'UI Design',
      'UX Design',
    ],
  ),
  CareerInfo(
    title: 'Cloud Engineer',
    description:
        'Build, manage and maintain cloud infrastructure and services.',
    salary: '₹4–15 LPA',
    demand: 'Very High',
    skills: [
      'AWS',
      'Azure',
      'Linux',
      'Networking',
      'Docker',
      'Cloud Computing',
    ],
  ),
];

// ============================================================
// MAIN APPLICATION
// ============================================================

class CareerPathApp extends StatelessWidget {
  const CareerPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareerPath AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3157D5),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF172554),
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8FAFC),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFF3157D5),
              width: 1.5,
            ),
          ),
        ),
      ),
      home: const AuthGate(),
    );
  }
}

// ============================================================
// AUTHENTICATION
// ============================================================

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: client.auth.authInfoListenable,
      builder: (context, authInfo, child) {
        if (authInfo is AuthSuccess) {
          return const CareerPathHome();
          }

        return const SignInPage();
      },
    );
  }
}

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 75,
                      height: 75,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EEFF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.rocket_launch_rounded,
                        size: 40,
                        color: Color(0xFF3157D5),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'CareerPath AI',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF172554),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Discover your career. Build your future.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),
                    SignInWidget(
                      client: client,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// MAIN NAVIGATION
// ============================================================

class CareerPathHome extends StatefulWidget {
  const CareerPathHome({super.key});

  @override
  State<CareerPathHome> createState() => _CareerPathHomeState();
}

class _CareerPathHomeState extends State<CareerPathHome> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    CareersPage(),
    SkillsPage(),
    RoadmapPage(),
    ResumePage(),
    StudentProfilePage(),
    LearningResourcesPage(),
    CareerToolsPage(),
  ];

  final List<String> pageTitles = [
    'Dashboard',
    'Explore Careers',
    'Skill Gap Analyzer',
    'Learning Roadmap',
    'Resume Builder',
    'Student Profile',
    'Learning Resources',
    'Career Tools',
  ];

  final List<IconData> icons = [
    Icons.dashboard_rounded,
    Icons.explore_rounded,
    Icons.analytics_rounded,
    Icons.route_rounded,
    Icons.description_rounded,
    Icons.person_rounded,
    Icons.menu_book_rounded,
    Icons.build_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 850;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(
                  Icons.rocket_launch_rounded,
                  color: Color(0xFF3157D5),
                ),
                const SizedBox(width: 10),
                const Text(
                  'CareerPath AI',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            actions: [
              // Quick access to the student's saved profile.
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Tooltip(
                  message: 'Open Student Profile',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () {
                      setState(() => selectedIndex = 5);
                    },
                    child: const CircleAvatar(
                      radius: 19,
                      backgroundColor: Color(0xFFE8EEFF),
                      child: Icon(
                        Icons.person_rounded,
                        color: Color(0xFF3157D5),
                        size: 23,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Sign out',
                onPressed: () async {
                  await client.auth.signOutDevice();
                },
                icon: const Icon(Icons.logout_rounded),
              ),
              const SizedBox(width: 12),
            ],
          ),
          body: Row(
            children: [
              if (isWide)
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => selectedIndex = index);
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: List.generate(
                    pageTitles.length,
                    (index) => NavigationRailDestination(
                      icon: Icon(icons[index]),
                      label: Text(pageTitles[index]),
                    ),
                  ),
                ),
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: List.generate(pages.length, (index) {
                    final isSelected = selectedIndex == index;
                    return IgnorePointer(
                      ignoring: !isSelected,
                      child: AnimatedOpacity(
                        opacity: isSelected ? 1 : 0,
                        duration: const Duration(milliseconds: 420),
                        curve: Curves.easeInOutCubic,
                        child: AnimatedSlide(
                          offset: isSelected ? Offset.zero : const Offset(0.035, 0),
                          duration: const Duration(milliseconds: 420),
                          curve: Curves.easeOutCubic,
                          child: TickerMode(
                            enabled: isSelected,
                            child: pages[index],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => selectedIndex = index);
                  },
                  destinations: List.generate(
                    pageTitles.length,
                    (index) => NavigationDestination(
                      icon: Icon(icons[index]),
                      label: pageTitles[index],
                    ),
                  ),
                ),
        );
      },
    );
  }
}

// ============================================================
// ANIMATED 3D-STYLE DASHBOARD HERO
// ============================================================

class _CareerHeroPanel extends StatefulWidget {
  const _CareerHeroPanel();

  @override
  State<_CareerHeroPanel> createState() => _CareerHeroPanelState();
}

class _CareerHeroPanelState extends State<_CareerHeroPanel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _motion;

  @override
  void initState() {
    super.initState();
    _motion = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 245),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF101B4D), Color(0xFF263FA3), Color(0xFF087E9B)],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x33213D91), blurRadius: 28, offset: Offset(0, 14)),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _HeroGlowPainter())),
          Positioned(
            right: 5,
            top: 0,
            bottom: 0,
            width: 245,
            child: AnimatedBuilder(
              animation: _motion,
              builder: (context, child) {
                final angle = _motion.value * math.pi * 2;
                return Transform.translate(
                  offset: Offset(0, math.sin(angle) * 9),
                  child: Transform.rotate(angle: math.sin(angle) * 0.045, child: child),
                );
              },
              child: const _CareerOrbitalArtwork(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 28, 220, 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                  ),
                  child: const Text(
                    'YOUR FUTURE, DESIGNED BY AI',
                    style: TextStyle(color: Color(0xFFBFEAFF), fontSize: 10,
                      letterSpacing: 1.4, fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 17),
                const Text(
                  'Build a career\nwithout limits.',
                  style: TextStyle(color: Colors.white, fontSize: 29,
                    height: 1.13, fontWeight: FontWeight.w800, letterSpacing: -0.6),
                ),
                const SizedBox(height: 12),
                Text(
                  'Explore your strengths. Master new skills.\nMove confidently towards your goals.',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.82),
                    height: 1.45, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CareerOrbitalArtwork extends StatelessWidget {
  const _CareerOrbitalArtwork();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 175, height: 175,
          decoration: BoxDecoration(shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              const Color(0xFF73E6FF).withValues(alpha: 0.30),
              const Color(0xFF73E6FF).withValues(alpha: 0.02),
              Colors.transparent,
            ])),
        ),
        Transform.rotate(angle: -0.48, child: Container(
          width: 205, height: 82,
          decoration: BoxDecoration(border: Border.all(
            color: const Color(0xFF8DEBFF).withValues(alpha: 0.65), width: 1.5),
            borderRadius: BorderRadius.circular(100)),
        )),
        Transform.rotate(angle: 0.72, child: Container(
          width: 185, height: 105,
          decoration: BoxDecoration(border: Border.all(
            color: Colors.white.withValues(alpha: 0.32), width: 1.2),
            borderRadius: BorderRadius.circular(100)),
        )),
        Container(
          width: 104, height: 104,
          decoration: BoxDecoration(shape: BoxShape.circle,
            gradient: const LinearGradient(begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFB5F4FF), Color(0xFF4B9CFF), Color(0xFF5148D8)]),
            boxShadow: [
              BoxShadow(color: const Color(0xFF54DFFF).withValues(alpha: 0.5),
                blurRadius: 32, spreadRadius: 4),
              const BoxShadow(color: Color(0x55000000), blurRadius: 18,
                offset: Offset(0, 12)),
            ]),
          child: const Icon(Icons.auto_awesome_rounded, size: 49, color: Colors.white),
        ),
        const Positioned(top: 28, right: 29,
          child: _FloatingGlassIcon(icon: Icons.psychology_alt_rounded, color: Color(0xFFB9F5FF))),
        const Positioned(bottom: 34, left: 19,
          child: _FloatingGlassIcon(icon: Icons.school_rounded, color: Color(0xFFFFD68A))),
        const Positioned(top: 54, left: 22,
          child: _FloatingGlassIcon(icon: Icons.insights_rounded, color: Color(0xFFB9C5FF))),
      ],
    );
  }
}

class _FloatingGlassIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _FloatingGlassIcon({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 43, height: 43,
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
      boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 13,
        offset: Offset(0, 7))],
    ),
    child: Icon(icon, color: color, size: 23),
  );
}

class _HeroGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()..color = const Color(0x227BEAFF);
    canvas.drawCircle(Offset(size.width * 0.82, size.height * 0.1), 95, glow);
    final dots = Paint()..color = const Color(0x668DEBFF);
    for (var i = 0; i < 24; i++) {
      canvas.drawCircle(Offset((i * 47.0) % size.width, (i * 31.0) % size.height),
        i % 3 == 0 ? 1.8 : 1.0, dots);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


// Reusable animated visual header used across the app sections.
class _AnimatedSectionVisual extends StatefulWidget {
  final String label;
  final IconData icon;
  final Color accent;

  const _AnimatedSectionVisual({
    required this.label,
    required this.icon,
    this.accent = const Color(0xFF72E6FF),
  });

  @override
  State<_AnimatedSectionVisual> createState() => _AnimatedSectionVisualState();
}

class _AnimatedSectionVisualState extends State<_AnimatedSectionVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF101B4D), Color(0xFF2549A5), Color(0xFF087E9B)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22213D91),
            blurRadius: 20,
            offset: Offset(0, 9),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _HeroGlowPainter())),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CAREERPATH AI  /  YOUR NEXT STEP',
                        style: TextStyle(
                          color: Color(0xFFBFEAFF),
                          fontSize: 9,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        widget.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 86,
                  height: 82,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      final angle = _controller.value * math.pi * 2;
                      return Transform.translate(
                        offset: Offset(0, math.sin(angle) * 5),
                        child: Transform.rotate(
                          angle: math.sin(angle) * 0.10,
                          child: child,
                        ),
                      );
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.45),
                              width: 1.2,
                            ),
                          ),
                        ),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [widget.accent, const Color(0xFF5265E8)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: widget.accent.withValues(alpha: 0.42),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(widget.icon, color: Colors.white, size: 25),
                        ),
                        const Positioned(
                          top: 2,
                          right: 4,
                          child: Icon(
                            Icons.auto_awesome,
                            color: Color(0xFFFFD68A),
                            size: 15,
                          ),
                        ),
                      ],
                    ),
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

// ============================================================
// DASHBOARD
// ============================================================

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _CareerHeroPanel(),
          const SizedBox(height: 24),
          const Text(
            'Welcome to CareerPath AI!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172554),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your personal AI-powered career development platform.',
            style: TextStyle(color: Colors.grey, fontSize: 15),
          ),
          const SizedBox(height: 25),
          GridView.count(
            crossAxisCount:
                MediaQuery.of(context).size.width > 900 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.4,
            children: const [
              _DashboardStatCard(
                title: 'Career Options',
                value: '6',
                icon: Icons.work_outline_rounded,
                color: Color(0xFF3157D5),
              ),
              _DashboardStatCard(
                title: 'Learning Paths',
                value: '6',
                icon: Icons.route_rounded,
                color: Color(0xFF0D9488),
              ),
              _DashboardStatCard(
                title: 'Resume Builder',
                value: 'Ready',
                icon: Icons.description_outlined,
                color: Color(0xFF9333EA),
              ),
              _DashboardStatCard(
                title: 'Skill Analysis',
                value: 'AI',
                icon: Icons.analytics_outlined,
                color: Color(0xFFEA580C),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            'Get Started',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          const Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              _DashboardActionCard(
                title: 'Explore Careers',
                description: 'Find career options that match your interests.',
                icon: Icons.explore_rounded,
              ),
              _DashboardActionCard(
                title: 'Analyze Skills',
                description: 'Identify the skills you need to develop.',
                icon: Icons.analytics_rounded,
              ),
              _DashboardActionCard(
                title: 'Build Resume',
                description: 'Create a professional job-ready resume.',
                icon: Icons.description_rounded,
              ),
              _DashboardActionCard(
                title: 'Learning Roadmap',
                description: 'Follow a structured learning journey.',
                icon: Icons.route_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _DashboardStatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 27),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardActionCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const _DashboardActionCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8EEFF), Color(0xFFD7F4FF)],
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, size: 27, color: const Color(0xFF3157D5)),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// CAREER EXPLORER
// ============================================================

class CareersPage extends StatelessWidget {
  const CareersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AnimatedSectionVisual(
            label: 'Explore career possibilities',
            icon: Icons.explore_rounded,
          ),
          const Text(
            'Explore Career Opportunities',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore different technology careers and their required skills.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 22),
          ...careerCatalogue.map(
            (career) => _CareerCard(career: career),
          ),
        ],
      ),
    );
  }
}

class _CareerCard extends StatelessWidget {
  final CareerInfo career;

  const _CareerCard({required this.career});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    career.title,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Icon(
                  Icons.trending_up_rounded,
                  color: Color(0xFF0D9488),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              career.description,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 20,
              runSpacing: 8,
              children: [
                Text('Salary: ${career.salary}'),
                Text('Demand: ${career.demand}'),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Required Skills',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: career.skills.map((skill) {
                return Chip(
                  label: Text(skill),
                  backgroundColor: const Color(0xFFE8EEFF),
                  side: BorderSide.none,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
// ============================================================
// SKILL GAP ANALYZER
// ============================================================

class SkillsPage extends StatefulWidget {
  const SkillsPage({super.key});

  @override
  State<SkillsPage> createState() => _SkillsPageState();
}

class _SkillsPageState extends State<SkillsPage> {
  final TextEditingController skillsController = TextEditingController();

  String selectedCareer = careerCatalogue.first.title;
  bool analyzed = false;

  List<String> matchedSkills = [];
  List<String> missingSkills = [];

  CareerInfo get selectedCareerInfo {
    return careerCatalogue.firstWhere(
      (career) => career.title == selectedCareer,
    );
  }

  void analyzeSkills() {
    final userSkills = skillsController.text
        .toLowerCase()
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toSet();

    final requiredSkills = selectedCareerInfo.skills;

    final aliases = <String, List<String>>{
      'programming': ['coding', 'programming language'],
      'data structures': ['dsa', 'data structure'],
      'algorithms': ['algorithm'],
      'oop': ['oops', 'object oriented programming'],
      'python': ['python programming'],
      'sql': ['mysql', 'database'],
      'excel': ['ms excel', 'microsoft excel'],
      'power bi': ['powerbi'],
      'machine learning': ['ml'],
      'deep learning': ['dl'],
      'cybersecurity': ['cyber security', 'information security'],
      'networking': ['computer networks', 'network'],
      'ethical hacking': ['penetration testing', 'pentesting'],
      'cloud computing': ['cloud'],
      'aws': ['amazon web services'],
      'azure': ['microsoft azure'],
      'ui design': ['user interface design'],
      'ux design': ['user experience design'],
      'data visualization': ['data visualisation'],
    };

    bool hasSkill(String requiredSkill) {
      final normalized = requiredSkill.toLowerCase();

      if (userSkills.contains(normalized)) {
        return true;
      }

      final alternatives = aliases[normalized] ?? [];

      return alternatives.any((alias) => userSkills.contains(alias));
    }

    final matched = requiredSkills.where(hasSkill).toList();
    final missing = requiredSkills.where((skill) => !hasSkill(skill)).toList();

    setState(() {
      matchedSkills = matched;
      missingSkills = missing;
      analyzed = true;
    });
  }

  @override
  void dispose() {
    skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final requiredCount = selectedCareerInfo.skills.length;
    final percentage = requiredCount == 0
        ? 0.0
        : matchedSkills.length / requiredCount;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AnimatedSectionVisual(
            label: 'Discover your skill strengths',
            icon: Icons.insights_rounded,
            accent: Color(0xFF8BE6C1),
          ),
          const Text(
            'Skill Gap Analyzer',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Discover which skills you already have and which skills you need for your target job.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '1. Select your target career',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: selectedCareer,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Choose job role',
                    ),
                    items: careerCatalogue.map((career) {
                      return DropdownMenuItem(
                        value: career.title,
                        child: Text(career.title),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedCareer = value;
                        analyzed = false;
                      });
                    },
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    '2. Enter your existing skills',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: skillsController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText:
                          'Example: Python, SQL, Excel, Communication',
                      helperText: 'Separate each skill using a comma.',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: analyzeSkills,
                      icon: const Icon(Icons.analytics_rounded),
                      label: const Text('Analyze My Skills'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (analyzed) ...[
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Skill Analysis',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Target role: $selectedCareer'),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        '${(percentage * 100).round()}%',
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3157D5),
                        ),
                      ),
                    ),
                    const Center(
                      child: Text(
                        'Skill Match',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 14),
                    LinearProgressIndicator(
                      value: percentage,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${matchedSkills.length} of $requiredCount required skills matched',
                    ),
                    const Divider(height: 30),
                    const Text(
                      'Skills You Have',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (matchedSkills.isEmpty)
                      const Text('No matching skills found.')
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: matchedSkills.map((skill) {
                          return Chip(
                            avatar: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 17,
                            ),
                            label: Text(skill),
                          );
                        }).toList(),
                      ),
                    const SizedBox(height: 20),
                    const Text(
                      'Skills You Need to Learn',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (missingSkills.isEmpty)
                      const Text(
                        'Excellent! You have all the listed required skills.',
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: missingSkills.map((skill) {
                          return Chip(
                            avatar: const Icon(
                              Icons.school_outlined,
                              color: Colors.red,
                              size: 17,
                            ),
                            label: Text(skill),
                            backgroundColor: const Color(0xFFFFEEEE),
                          );
                        }).toList(),
                      ),
                    const SizedBox(height: 18),
                    const Text(
                      'Recommendation',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      missingSkills.isEmpty
                          ? 'Continue practicing your skills and build projects to strengthen your portfolio.'
                          : 'Focus on learning ${missingSkills.take(3).join(', ')} first. Then practice through small projects.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ============================================================
// LEARNING RESOURCES
// ============================================================

class LearningResource {
  final String title;
  final String category;
  final String description;
  final String url;
  final IconData icon;

  const LearningResource({
    required this.title,
    required this.category,
    required this.description,
    required this.url,
    required this.icon,
  });
}

const List<LearningResource> learningResources = [
  LearningResource(
    title: 'Learn C Programming',
    category: 'Programming',
    description: 'Learn C programming fundamentals.',
    url: 'https://www.learn-c.org/',
    icon: Icons.code,
  ),
  LearningResource(
    title: 'Learn C++',
    category: 'Programming',
    description: 'Learn C++ concepts and programming.',
    url: 'https://www.learncpp.com/',
    icon: Icons.code,
  ),
  LearningResource(
    title: 'Java Tutorials',
    category: 'Programming',
    description: 'Learn Java programming from the basics.',
    url: 'https://dev.java/learn/',
    icon: Icons.coffee,
  ),
  LearningResource(
    title: 'Python',
    category: 'Programming',
    description: 'Official Python beginner tutorial.',
    url: 'https://docs.python.org/3/tutorial/',
    icon: Icons.code,
  ),
  LearningResource(
    title: 'LeetCode',
    category: 'Practice',
    description: 'Practice coding and problem-solving.',
    url: 'https://leetcode.com/',
    icon: Icons.terminal,
  ),
  LearningResource(
    title: 'MDN Web Docs',
    category: 'Web Development',
    description: 'Learn HTML, CSS and JavaScript.',
    url: 'https://developer.mozilla.org/',
    icon: Icons.web,
  ),
  LearningResource(
    title: 'Kaggle',
    category: 'Data Science',
    description: 'Learn data science and machine learning.',
    url: 'https://www.kaggle.com/learn',
    icon: Icons.bar_chart,
  ),
  LearningResource(
    title: 'Cisco Networking Academy',
    category: 'Networking',
    description: 'Learn networking and cybersecurity.',
    url: 'https://www.netacad.com/',
    icon: Icons.security,
  ),
  LearningResource(
    title: 'GitHub Docs',
    category: 'Development Tools',
    description: 'Learn Git and GitHub workflows.',
    url: 'https://docs.github.com/',
    icon: Icons.source,
  ),
  LearningResource(
    title: 'AWS Training',
    category: 'Cloud',
    description: 'Learn cloud computing with AWS.',
    url: 'https://aws.amazon.com/training/',
    icon: Icons.cloud,
  ),
];

class LearningResourcesPage extends StatefulWidget {
  const LearningResourcesPage({super.key});

  @override
  State<LearningResourcesPage> createState() =>
      _LearningResourcesPageState();
}

class _LearningResourcesPageState extends State<LearningResourcesPage> {
  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Programming',
    'Practice',
    'Web Development',
    'Data Science',
    'Networking',
    'Development Tools',
    'Cloud',
  ];

  Future<void> openResource(String url) async {
    final uri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open this resource.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Unable to open link: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredResources = selectedCategory == 'All'
        ? learningResources
        : learningResources
            .where((resource) => resource.category == selectedCategory)
            .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AnimatedSectionVisual(
            label: 'Learn. Practice. Grow.',
            icon: Icons.menu_book_rounded,
            accent: Color(0xFFFFD68A),
          ),
          const Text(
            'Learning Resources',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Explore useful websites to improve your technical skills.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: categories.map((category) {
              return ChoiceChip(
                label: Text(category),
                selected: selectedCategory == category,
                onSelected: (_) {
                  setState(() => selectedCategory = category);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          ...filteredResources.map(
            (resource) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE8EEFF),
                  child: Icon(
                    resource.icon,
                    color: const Color(0xFF3157D5),
                  ),
                ),
                title: Text(
                  resource.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(resource.description),
                ),
                trailing: IconButton(
                  tooltip: 'Open resource',
                  icon: const Icon(Icons.open_in_new),
                  onPressed: () => openResource(resource.url),
                ),
                onTap: () => openResource(resource.url),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CAREER TOOLS
// ============================================================

class CareerToolsPage extends StatelessWidget {
  const CareerToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      (
        'Resume Builder',
        'Create a professional resume for job applications.',
        Icons.description_rounded,
      ),
      (
        'Skill Gap Analyzer',
        'Find the skills required for your selected career.',
        Icons.analytics_rounded,
      ),
      (
        'Learning Roadmap',
        'Follow a step-by-step career learning plan.',
        Icons.route_rounded,
      ),
      (
        'Learning Resources',
        'Find websites to learn and practice technical skills.',
        Icons.menu_book_rounded,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AnimatedSectionVisual(
            label: 'Tools for your next opportunity',
            icon: Icons.build_rounded,
            accent: Color(0xFFC4B5FD),
          ),
          const Text(
            'Career Development Tools',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tools to help you prepare for your future career.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ...tools.map(
            (tool) => Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                contentPadding: const EdgeInsets.all(18),
                leading: Icon(
                  tool.$3,
                  size: 32,
                  color: const Color(0xFF3157D5),
                ),
                title: Text(
                  tool.$1,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(tool.$2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CAREER ROADMAP DATA
// ============================================================

List<String> roadmapFor(String career) {
  switch (career) {
    case 'Software Developer':
      return [
        'Learn programming fundamentals',
        'Understand variables, loops and functions',
        'Learn Object-Oriented Programming',
        'Study Data Structures',
        'Practice Algorithms',
        'Learn SQL and databases',
        'Learn Git and GitHub',
        'Build real-world projects',
        'Practice coding interview questions',
        'Prepare your resume and apply for jobs',
      ];

    case 'Data Analyst':
      return [
        'Learn Excel fundamentals',
        'Learn SQL basics',
        'Learn Python programming',
        'Understand statistics',
        'Learn Pandas and NumPy',
        'Learn data cleaning',
        'Learn Power BI or Tableau',
        'Create data visualizations',
        'Build data analysis projects',
        'Prepare a portfolio and apply for jobs',
      ];

    case 'AI / ML Engineer':
      return [
        'Learn Python programming',
        'Study mathematics and statistics',
        'Learn NumPy and Pandas',
        'Understand machine learning basics',
        'Study supervised learning',
        'Study unsupervised learning',
        'Learn deep learning',
        'Explore TensorFlow or PyTorch',
        'Build machine learning projects',
        'Prepare your portfolio and apply for jobs',
      ];

    case 'Cybersecurity Analyst':
      return [
        'Learn computer fundamentals',
        'Study networking basics',
        'Learn Linux commands',
        'Understand operating systems',
        'Study cybersecurity fundamentals',
        'Learn security tools',
        'Practice in legal lab environments',
        'Understand common security vulnerabilities',
        'Build practical security projects',
        'Prepare for cybersecurity interviews',
      ];

    case 'UI/UX Designer':
      return [
        'Understand UI and UX fundamentals',
        'Learn design principles',
        'Study color theory and typography',
        'Learn Figma',
        'Practice wireframing',
        'Create prototypes',
        'Understand user research',
        'Design responsive interfaces',
        'Build a design portfolio',
        'Prepare for design interviews',
      ];

    case 'Cloud Engineer':
      return [
        'Learn computer networking',
        'Understand Linux fundamentals',
        'Learn cloud computing concepts',
        'Study AWS or Azure fundamentals',
        'Understand virtual machines',
        'Learn cloud storage and databases',
        'Study Docker basics',
        'Understand cloud security',
        'Build cloud projects',
        'Prepare for cloud certifications and jobs',
      ];

    default:
      return [
        'Explore the career field',
        'Learn the fundamentals',
        'Study the required technical skills',
        'Practice regularly',
        'Build projects',
        'Create a portfolio',
        'Prepare your resume',
        'Practice interview questions',
        'Apply for internships',
        'Apply for jobs',
      ];
  }
}

// ============================================================
// ROADMAP PAGE
// ============================================================

class RoadmapPage extends StatefulWidget {
  const RoadmapPage({super.key});

  @override
  State<RoadmapPage> createState() => _RoadmapPageState();
}

class _RoadmapPageState extends State<RoadmapPage> {
  String selectedCareer = 'Software Developer';
  List<bool> completedSteps = List<bool>.filled(10, false);

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    loadRoadmap();
  }

  Future<void> loadRoadmap() async {
    try {
      final saved = await client.studentRoadmap.getMyRoadmap();

      if (saved != null && mounted) {
        final savedCareer = saved.targetCareer;
        final savedSteps = saved.completedSteps;

        setState(() {
          if (careerCatalogue.any((career) => career.title == savedCareer)) {
            selectedCareer = savedCareer;
          }

          if (savedSteps.isNotEmpty) {
            final values = savedSteps.split(',');

            completedSteps = List<bool>.generate(
              10,
              (index) => index < values.length && values[index] == '1',
            );
          }
        });
      }
    } catch (error) {
      debugPrint('Could not load roadmap: $error');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> saveRoadmap() async {
    setState(() => isSaving = true);

    try {
      final completed = completedSteps
          .map((value) => value ? '1' : '0')
          .join(',');

      await client.studentRoadmap.saveMyRoadmap(
        selectedCareer,
        completed,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Roadmap saved successfully.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save roadmap: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = roadmapFor(selectedCareer);
    final completedCount = completedSteps.where((v) => v).length;

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _AnimatedSectionVisual(
            label: 'Your journey, step by step',
            icon: Icons.route_rounded,
            accent: Color(0xFFFFD68A),
          ),
          const Text(
            'Your Learning Roadmap',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Track your progress as you prepare for your target career.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: DropdownButtonFormField<String>(
                initialValue: selectedCareer,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Select your career',
                ),
                items: careerCatalogue.map((career) {
                  return DropdownMenuItem(
                    value: career.title,
                    child: Text(career.title),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    selectedCareer = value;
                    completedSteps = List<bool>.filled(10, false);
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$completedCount of 10 steps completed',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: completedCount / 10,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(completedCount * 10)}% completed',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          ...List.generate(steps.length, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: completedSteps[index],
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  steps[index],
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    decoration: completedSteps[index]
                        ? TextDecoration.lineThrough
                        : null,
                    color: completedSteps[index] ? Colors.grey : null,
                  ),
                ),
                secondary: CircleAvatar(
                  backgroundColor: const Color(0xFFE8EEFF),
                  child: Text('${index + 1}'),
                ),
                onChanged: (value) {
                  setState(() {
                    completedSteps[index] = value ?? false;
                  });
                },
              ),
            );
          }),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: isSaving ? null : saveRoadmap,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(isSaving ? 'Saving...' : 'Save My Progress'),
            ),
          ),
        ],
      ),
    );
  }
}
// ============================================================
// PROFESSIONAL RESUME BUILDER
// ============================================================

class ResumePage extends StatefulWidget {
  const ResumePage({super.key});

  @override
  State<ResumePage> createState() => _ResumePageState();
}

class _ResumePageState extends State<ResumePage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final addressController = TextEditingController();
  final summaryController = TextEditingController();

  // 10th education
  final tenthSchoolController = TextEditingController();
  final tenthBoardController = TextEditingController();
  final tenthYearController = TextEditingController();
  final tenthPercentageController = TextEditingController();

  // Intermediate education
  final intermediateCollegeController = TextEditingController();
  final intermediateGroupController = TextEditingController();
  final intermediateBoardController = TextEditingController();
  final intermediateYearController = TextEditingController();
  final intermediatePercentageController = TextEditingController();

  // B.Tech education
  final btechCollegeController = TextEditingController();
  final btechUniversityController = TextEditingController();
  final btechBranchController = TextEditingController();
  final btechYearController = TextEditingController();
  final btechCgpaController = TextEditingController();

  // Other resume details
  final educationController = TextEditingController();
  final skillsController = TextEditingController();
  final projectsController = TextEditingController();
  final experienceController = TextEditingController();
  final certificationsController = TextEditingController();
  final linksController = TextEditingController();
  final languagesController = TextEditingController();
  final hobbiesController = TextEditingController();
  final achievementsController = TextEditingController();

  bool isLoading = true;
  bool isSaving = false;
  bool isGeneratingPdf = false;

  @override
  void initState() {
    super.initState();
    loadResume();
  }

  Future<void> loadResume() async {
    try {
      final resume = await client.studentResume.getMyResume();

      if (resume != null) {
        fullNameController.text = resume.fullName;
        emailController.text = resume.email;
        phoneController.text = resume.phone;
        locationController.text = resume.location;
        summaryController.text = resume.professionalSummary;

        educationController.text = resume.education;
        skillsController.text = resume.skills;
        projectsController.text = resume.projects;
        experienceController.text = resume.experience;
        certificationsController.text = resume.certifications;
        linksController.text = resume.links;

        addressController.text = resume.address ?? '';

        tenthSchoolController.text = resume.tenthSchool ?? '';
        tenthBoardController.text = resume.tenthBoard ?? '';
        tenthYearController.text = resume.tenthYear ?? '';
        tenthPercentageController.text = resume.tenthPercentage ?? '';

        intermediateCollegeController.text =
            resume.intermediateCollege ?? '';
        intermediateGroupController.text =
            resume.intermediateGroup ?? '';
        intermediateBoardController.text =
            resume.intermediateBoard ?? '';
        intermediateYearController.text = resume.intermediateYear ?? '';
        intermediatePercentageController.text =
            resume.intermediatePercentage ?? '';

        btechCollegeController.text = resume.btechCollege ?? '';
        btechUniversityController.text = resume.btechUniversity ?? '';
        btechBranchController.text = resume.btechBranch ?? '';
        btechYearController.text = resume.btechYear ?? '';
        btechCgpaController.text = resume.btechCgpa ?? '';

        languagesController.text = resume.languages ?? '';
        hobbiesController.text = resume.hobbies ?? '';
        achievementsController.text = resume.achievements ?? '';
      }
    } catch (error) {
      debugPrint('Resume loading error: $error');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> saveResume() async {
    if (fullNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name.')),
      );
      return;
    }

    setState(() => isSaving = true);

    try {
      await client.studentResume.saveMyResume(
        fullNameController.text.trim(),
        emailController.text.trim(),
        phoneController.text.trim(),
        locationController.text.trim(),
        summaryController.text.trim(),
        educationController.text.trim(),
        skillsController.text.trim(),
        projectsController.text.trim(),
        experienceController.text.trim(),
        certificationsController.text.trim(),
        linksController.text.trim(),

        // Additional details
        addressController.text.trim(),
        tenthSchoolController.text.trim(),
        tenthBoardController.text.trim(),
        tenthYearController.text.trim(),
        tenthPercentageController.text.trim(),
        intermediateCollegeController.text.trim(),
        intermediateGroupController.text.trim(),
        intermediateBoardController.text.trim(),
        intermediateYearController.text.trim(),
        intermediatePercentageController.text.trim(),
        btechCollegeController.text.trim(),
        btechUniversityController.text.trim(),
        btechBranchController.text.trim(),
        btechYearController.text.trim(),
        btechCgpaController.text.trim(),
        languagesController.text.trim(),
        hobbiesController.text.trim(),
        achievementsController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Professional resume saved successfully!'),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Resume save failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
    }
  }

  List<String> getLines(String value) {
    return value
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  void addPdfSection(
    pw.Document document,
    String heading,
    String content,
  ) {
    if (content.trim().isEmpty) return;

    document.addPage(
      pw.MultiPage(
        pageFormat: pdf.PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(38),
        build: (context) => [
          pw.Text(
            heading.toUpperCase(),
            style: pw.TextStyle(
              fontSize: 15,
              fontWeight: pw.FontWeight.bold,
              color: pdf.PdfColors.blue900,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Container(
            height: 1.5,
            color: pdf.PdfColors.blue700,
          ),
          pw.SizedBox(height: 9),
          pw.Text(
            content,
            style: const pw.TextStyle(
              fontSize: 10,
              lineSpacing: 4,
            ),
          ),
          pw.SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> generatePdf() async {
    if (fullNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter your name before generating your resume.'),
        ),
      );
      return;
    }

    setState(() => isGeneratingPdf = true);

    try {
      final document = pw.Document();

      final contactDetails = [
        emailController.text.trim(),
        phoneController.text.trim(),
        locationController.text.trim(),
      ].where((value) => value.isNotEmpty).join('  |  ');

      final address = addressController.text.trim();

      final educationDetails = [
        if (tenthSchoolController.text.trim().isNotEmpty)
          '10th School: ${tenthSchoolController.text.trim()}',
        if (tenthBoardController.text.trim().isNotEmpty)
          'Board: ${tenthBoardController.text.trim()}',
        if (tenthYearController.text.trim().isNotEmpty)
          'Year: ${tenthYearController.text.trim()}',
        if (tenthPercentageController.text.trim().isNotEmpty)
          'Percentage: ${tenthPercentageController.text.trim()}',
        if (intermediateCollegeController.text.trim().isNotEmpty)
          '\nIntermediate College: ${intermediateCollegeController.text.trim()}',
        if (intermediateGroupController.text.trim().isNotEmpty)
          'Group: ${intermediateGroupController.text.trim()}',
        if (intermediateBoardController.text.trim().isNotEmpty)
          'Board: ${intermediateBoardController.text.trim()}',
        if (intermediateYearController.text.trim().isNotEmpty)
          'Year: ${intermediateYearController.text.trim()}',
        if (intermediatePercentageController.text.trim().isNotEmpty)
          'Percentage: ${intermediatePercentageController.text.trim()}',
        if (btechCollegeController.text.trim().isNotEmpty)
          '\nB.Tech College: ${btechCollegeController.text.trim()}',
        if (btechUniversityController.text.trim().isNotEmpty)
          'University: ${btechUniversityController.text.trim()}',
        if (btechBranchController.text.trim().isNotEmpty)
          'Branch: ${btechBranchController.text.trim()}',
        if (btechYearController.text.trim().isNotEmpty)
          'Passing Year: ${btechYearController.text.trim()}',
        if (btechCgpaController.text.trim().isNotEmpty)
          'CGPA: ${btechCgpaController.text.trim()}',
        if (educationController.text.trim().isNotEmpty)
          '\nOther Education:\n${educationController.text.trim()}',
      ].join('\n');

      document.addPage(
        pw.MultiPage(
          pageFormat: pdf.PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(38),
          build: (context) => [
            pw.Text(
              fullNameController.text.trim().toUpperCase(),
              style: pw.TextStyle(
                fontSize: 25,
                fontWeight: pw.FontWeight.bold,
                color: pdf.PdfColors.blue900,
              ),
            ),
            pw.SizedBox(height: 8),
            if (contactDetails.isNotEmpty)
              pw.Text(
                contactDetails,
                style: const pw.TextStyle(fontSize: 9),
              ),
            if (address.isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text(
                address,
                style: const pw.TextStyle(fontSize: 9),
              ),
            ],
            pw.SizedBox(height: 16),
            if (summaryController.text.trim().isNotEmpty) ...[
              pw.Text(
                'PROFESSIONAL SUMMARY',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                summaryController.text.trim(),
                style: const pw.TextStyle(
                  fontSize: 10,
                  lineSpacing: 4,
                ),
              ),
              pw.SizedBox(height: 15),
            ],
            if (educationDetails.isNotEmpty) ...[
              pw.Text(
                'EDUCATION',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                educationDetails,
                style: const pw.TextStyle(
                  fontSize: 10,
                  lineSpacing: 4,
                ),
              ),
              pw.SizedBox(height: 15),
            ],
            if (skillsController.text.trim().isNotEmpty) ...[
              pw.Text(
                'TECHNICAL SKILLS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                getLines(skillsController.text)
                    .map((line) => '• $line')
                    .join('\n'),
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 15),
            ],
            if (projectsController.text.trim().isNotEmpty) ...[
              pw.Text(
                'PROJECTS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                projectsController.text.trim(),
                style: const pw.TextStyle(
                  fontSize: 10,
                  lineSpacing: 4,
                ),
              ),
              pw.SizedBox(height: 15),
            ],
            if (experienceController.text.trim().isNotEmpty) ...[
              pw.Text(
                'EXPERIENCE / INTERNSHIPS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                experienceController.text.trim(),
                style: const pw.TextStyle(
                  fontSize: 10,
                  lineSpacing: 4,
                ),
              ),
              pw.SizedBox(height: 15),
            ],
            if (certificationsController.text.trim().isNotEmpty) ...[
              pw.Text(
                'CERTIFICATIONS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                certificationsController.text.trim(),
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 15),
            ],
            if (linksController.text.trim().isNotEmpty) ...[
              pw.Text(
                'PROFESSIONAL LINKS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                linksController.text.trim(),
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 15),
            ],
            if (languagesController.text.trim().isNotEmpty) ...[
              pw.Text(
                'LANGUAGES',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                languagesController.text.trim(),
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 15),
            ],
            if (achievementsController.text.trim().isNotEmpty) ...[
              pw.Text(
                'ACHIEVEMENTS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                achievementsController.text.trim(),
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.SizedBox(height: 15),
            ],
            if (hobbiesController.text.trim().isNotEmpty) ...[
              pw.Text(
                'INTERESTS',
                style: pw.TextStyle(
                  fontSize: 15,
                  fontWeight: pw.FontWeight.bold,
                  color: pdf.PdfColors.blue900,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                hobbiesController.text.trim(),
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ],
        ),
      );

      await Printing.layoutPdf(
        onLayout: (format) async => document.save(),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF generation failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isGeneratingPdf = false);
      }
    }
  }

  Widget sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172554),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget resumeField(
    String label,
    TextEditingController controller, {
    String? hint,
    int lines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: lines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          alignLabelWithHint: lines > 1,
        ),
      ),
    );
  }

  @override
  void dispose() {
    final controllers = [
      fullNameController,
      emailController,
      phoneController,
      locationController,
      addressController,
      summaryController,
      tenthSchoolController,
      tenthBoardController,
      tenthYearController,
      tenthPercentageController,
      intermediateCollegeController,
      intermediateGroupController,
      intermediateBoardController,
      intermediateYearController,
      intermediatePercentageController,
      btechCollegeController,
      btechUniversityController,
      btechBranchController,
      btechYearController,
      btechCgpaController,
      educationController,
      skillsController,
      projectsController,
      experienceController,
      certificationsController,
      linksController,
      languagesController,
      hobbiesController,
      achievementsController,
    ];

    for (final controller in controllers) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _AnimatedSectionVisual(
                label: 'Present your best professional self',
                icon: Icons.description_rounded,
                accent: Color(0xFFC4B5FD),
              ),
              const Text(
                'Professional Resume Builder',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create a professional resume for internships and job applications.',
                style: TextStyle(color: Colors.grey),
              ),

              // Personal information
              sectionTitle(
                '1. Personal Information',
                'Enter your basic contact details.',
              ),
              resumeField('Full Name *', fullNameController),
              resumeField(
                'Email Address',
                emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              resumeField(
                'Phone Number',
                phoneController,
                keyboardType: TextInputType.phone,
              ),
              resumeField('City / Location', locationController),
              resumeField(
                'Full Address',
                addressController,
                lines: 2,
              ),

              // Professional summary
              sectionTitle(
                '2. Professional Summary',
                'Write a short introduction about your education, interests and career goals.',
              ),
              resumeField(
                'Professional Summary',
                summaryController,
                lines: 5,
                hint: 'Example: Motivated IT student interested in software development...',
              ),

              // SSC
              sectionTitle(
                '3. 10th / SSC Education',
                'Enter your secondary school details.',
              ),
              resumeField('School Name', tenthSchoolController),
              resumeField('Board', tenthBoardController),
              resumeField('Passing Year', tenthYearController),
              resumeField('Percentage / CGPA', tenthPercentageController),

              // Intermediate
              sectionTitle(
                '4. Intermediate Education',
                'Enter your Intermediate or Diploma details.',
              ),
              resumeField('College Name', intermediateCollegeController),
              resumeField('Group', intermediateGroupController),
              resumeField('Board', intermediateBoardController),
              resumeField('Passing Year', intermediateYearController),
              resumeField(
                'Percentage / CGPA',
                intermediatePercentageController,
              ),

              // BTech
              sectionTitle(
                '5. B.Tech Education',
                'Enter your current degree details.',
              ),
              resumeField('College Name', btechCollegeController),
              resumeField('University', btechUniversityController),
              resumeField('Branch', btechBranchController),
              resumeField('Expected Passing Year', btechYearController),
              resumeField('CGPA', btechCgpaController),

              // Other education
              sectionTitle(
                '6. Other Education',
                'Add any additional courses or educational qualifications.',
              ),
              resumeField(
                'Other Education',
                educationController,
                lines: 3,
              ),

              // Skills
              sectionTitle(
                '7. Technical Skills',
                'Enter your technical and professional skills.',
              ),
              resumeField(
                'Skills',
                skillsController,
                lines: 4,
                hint: 'Example: Java, Python, SQL, Flutter, Communication',
              ),

              // Projects
              sectionTitle(
                '8. Projects',
                'Describe your academic and personal projects.',
              ),
              resumeField(
                'Projects',
                projectsController,
                lines: 5,
                hint: 'Project name, technologies used and your contribution.',
              ),

              // Experience
              sectionTitle(
                '9. Experience / Internships',
                'Add your internship, work or volunteering experience.',
              ),
              resumeField(
                'Experience',
                experienceController,
                lines: 4,
              ),

              // Certifications
              sectionTitle(
                '10. Certifications',
                'Add relevant courses and certificates.',
              ),
              resumeField(
                'Certifications',
                certificationsController,
                lines: 3,
              ),

              // Links
              sectionTitle(
                '11. Professional Links',
                'Add your portfolio, GitHub and LinkedIn profiles.',
              ),
              resumeField(
                'LinkedIn / GitHub / Portfolio',
                linksController,
                lines: 3,
              ),

              // Languages and interests
              sectionTitle(
                '12. Languages and Interests',
                'Add languages you know and your interests.',
              ),
              resumeField('Languages', languagesController),
              resumeField('Hobbies / Interests', hobbiesController),

              // Achievements
              sectionTitle(
                '13. Achievements',
                'Add awards, hackathons and accomplishments.',
              ),
              resumeField(
                'Achievements',
                achievementsController,
                lines: 4,
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: isSaving ? null : saveResume,
                  icon: isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save_rounded),
                  label: Text(
                    isSaving ? 'Saving Resume...' : 'Save Resume',
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: isGeneratingPdf ? null : generatePdf,
                  icon: isGeneratingPdf
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.picture_as_pdf_rounded),
                  label: Text(
                    isGeneratingPdf
                        ? 'Generating PDF...'
                        : 'Generate / Print Professional Resume',
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// STUDENT PROFILE
// ============================================================

class StudentProfilePage extends StatefulWidget {
  const StudentProfilePage({super.key});

  @override
  State<StudentProfilePage> createState() => _StudentProfilePageState();
}

class _StudentProfilePageState extends State<StudentProfilePage> {
  final fullNameController = TextEditingController();
  final collegeController = TextEditingController();
  final branchController = TextEditingController();
  final studyYearController = TextEditingController();
  final skillsController = TextEditingController();
  final interestsController = TextEditingController();

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final profile = await client.studentProfile.getMyProfile();

      if (profile != null) {
        fullNameController.text = profile.fullName;
        collegeController.text = profile.college;
        branchController.text = profile.branch;
        studyYearController.text = profile.studyYear;
        skillsController.text = profile.skills;
        interestsController.text = profile.interests;
      }
    } catch (error) {
      debugPrint('Profile loading error: $error');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> saveProfile() async {
    setState(() => isSaving = true);

    try {
      await client.studentProfile.saveMyProfile(
        fullNameController.text.trim(),
        collegeController.text.trim(),
        branchController.text.trim(),
        studyYearController.text.trim(),
        skillsController.text.trim(),
        interestsController.text.trim(),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Student profile saved successfully!'),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile save failed: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
    }
  }

  Widget profileField(
    String label,
    TextEditingController controller, {
    int lines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: lines > 1,
        ),
      ),
    );
  }

  @override
  void dispose() {
    fullNameController.dispose();
    collegeController.dispose();
    branchController.dispose();
    studyYearController.dispose();
    skillsController.dispose();
    interestsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _AnimatedSectionVisual(
                label: 'Your academic and career identity',
                icon: Icons.person_rounded,
                accent: Color(0xFF8BE6C1),
              ),
              const Text(
                'Student Profile',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Manage your academic and career information.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: Color(0xFFE8EEFF),
                        child: Icon(
                          Icons.person_rounded,
                          size: 38,
                          color: Color(0xFF3157D5),
                        ),
                      ),
                      const SizedBox(height: 22),
                      profileField('Full Name', fullNameController),
                      profileField('College', collegeController),
                      profileField('Branch', branchController),
                      profileField('Study Year', studyYearController),
                      profileField(
                        'Skills',
                        skillsController,
                        lines: 3,
                      ),
                      profileField(
                        'Career Interests',
                        interestsController,
                        lines: 3,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: isSaving ? null : saveProfile,
                          icon: const Icon(Icons.save_rounded),
                          label: Text(
                            isSaving ? 'Saving...' : 'Save Profile',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}