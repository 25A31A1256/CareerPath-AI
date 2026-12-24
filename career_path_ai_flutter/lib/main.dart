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
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF071329),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF08162F),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xE6102748),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0x6645CFFF), width: 1),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xFF173B68),
          selectedColor: const Color(0xFF155E75),
          disabledColor: const Color(0xFF17304F),
          secondarySelectedColor: const Color(0xFF155E75),
          labelStyle: const TextStyle(color: Color(0xFFE6F4FF), fontWeight: FontWeight.w600),
          secondaryLabelStyle: const TextStyle(color: Color(0xFFE6F4FF)),
          checkmarkColor: const Color(0xFF67E8F9),
          side: const BorderSide(color: Color(0x8845CFFF)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF102746),
          hintStyle: const TextStyle(color: Color(0xFF9FB5D3)),
          labelStyle: const TextStyle(color: Color(0xFFBBD0EC)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0x6645CFFF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0x6645CFFF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFF54D8FF),
              width: 1.6,
            ),
          ),
        ),
      ),
      home: const CareerPathHome(),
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

  // Dashboard cards use this callback to open the matching page.
  List<Widget> get pages => [
        DashboardPage(onNavigate: _openPage),
        const CareersPage(),
        const SkillsPage(),
        const RoadmapPage(),
        const ResumePage(),
        const StudentProfilePage(),
        const LearningResourcesPage(),
        CareerToolsPage(onNavigate: _openPage),
      ];

  void _openPage(int index) {
    if (index < 0 || index >= pageTitles.length) return;
    setState(() => selectedIndex = index);
  }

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
                  backgroundColor: const Color(0xFF0A1A36),
                  selectedIconTheme: const IconThemeData(color: Color(0xFF54D8FF), size: 25),
                  unselectedIconTheme: const IconThemeData(color: Color(0xFFB5C9E8), size: 23),
                  selectedLabelTextStyle: const TextStyle(color: Color(0xFF75E3FF), fontWeight: FontWeight.bold, fontSize: 12),
                  unselectedLabelTextStyle: const TextStyle(color: Color(0xFFB5C9E8), fontSize: 12),
                  indicatorColor: const Color(0xFF173B68),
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
                  children: [
                    const Positioned.fill(
                      child: IgnorePointer(child: _CareerPathAnimatedBackground()),
                    ),
                    Positioned.fill(
                      child: IndexedStack(
                        index: selectedIndex,
                        children: pages,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  backgroundColor: const Color(0xFF08162F),
                  indicatorColor: const Color(0xFF173B68),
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
// DASHBOARD
// ============================================================

class DashboardPage extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const DashboardPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final columns = width > 1100 ? 4 : (width > 650 ? 2 : 1);

    return Stack(
      children: [
        SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF172554), Color(0xFF3157D5), Color(0xFF6287F5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(color: Color(0x333157D5), blurRadius: 26, offset: Offset(0, 12)),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('WELCOME BACK', style: TextStyle(color: Color(0xFFCBD5FF), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
                      SizedBox(height: 10),
                      Text('Build your future\nwith confidence.', style: TextStyle(color: Colors.white, fontSize: 29, height: 1.15, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text('Explore careers, strengthen your skills and create your professional journey.', style: TextStyle(color: Color(0xFFE0E7FF), fontSize: 14, height: 1.5)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                const _DashboardHeroOrb(),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('Your Career Workspace', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          const Text('Tap any card to open that section.', style: TextStyle(color: Color(0xFFB8C7E8), fontSize: 14)),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: columns,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: width < 650 ? 2.5 : 2.05,
            children: [
              _DashboardStatCard(title: 'Career Options', value: '6', icon: Icons.work_outline_rounded, color: const Color(0xFF3157D5), onTap: () => onNavigate(1)),
              _DashboardStatCard(title: 'Learning Paths', value: '6', icon: Icons.route_rounded, color: const Color(0xFF0D9488), onTap: () => onNavigate(3)),
              _DashboardStatCard(title: 'Resume Builder', value: 'Ready', icon: Icons.description_outlined, color: const Color(0xFF9333EA), onTap: () => onNavigate(4)),
              _DashboardStatCard(title: 'Skill Analysis', value: 'AI', icon: Icons.analytics_outlined, color: const Color(0xFFEA580C), onTap: () => onNavigate(2)),
            ],
          ),
          const SizedBox(height: 30),
          const Text('Quick Actions', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          const Text('Choose where you want to continue.', style: TextStyle(color: Color(0xFFB8C7E8), fontSize: 14)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              _DashboardActionCard(title: 'Explore Careers', description: 'Find career options that match your interests.', icon: Icons.explore_rounded, onTap: () => onNavigate(1)),
              _DashboardActionCard(title: 'Analyze Skills', description: 'Identify the skills you need to develop.', icon: Icons.analytics_rounded, onTap: () => onNavigate(2)),
              _DashboardActionCard(title: 'Build Resume', description: 'Create a professional job-ready resume.', icon: Icons.description_rounded, onTap: () => onNavigate(4)),
              _DashboardActionCard(title: 'Learning Roadmap', description: 'Follow a structured learning journey.', icon: Icons.route_rounded, onTap: () => onNavigate(3)),
              _DashboardActionCard(title: 'Student Profile', description: 'View and update your student details.', icon: Icons.person_rounded, onTap: () => onNavigate(5)),
              _DashboardActionCard(title: 'Learning Resources', description: 'Find useful learning material.', icon: Icons.menu_book_rounded, onTap: () => onNavigate(6)),
              _DashboardActionCard(title: 'Career Tools', description: 'Open tools for your career preparation.', icon: Icons.build_rounded, onTap: () => onNavigate(7)),
            ],
          ),
        ],
      ),
        ),
      ],
    );
  }
}

class _CareerPathAnimatedBackground extends StatefulWidget {
  const _CareerPathAnimatedBackground();

  @override
  State<_CareerPathAnimatedBackground> createState() =>
      _CareerPathAnimatedBackgroundState();
}

class _CareerPathAnimatedBackgroundState
    extends State<_CareerPathAnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => CustomPaint(
        painter: _CareerPathBackgroundPainter(_controller.value),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _CareerPathBackgroundPainter extends CustomPainter {
  final double progress;
  _CareerPathBackgroundPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final phase = progress * 2 * math.pi;

    // Deep midnight background with a subtle blue-violet gradient.
    final base = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF050B1C),
          Color(0xFF0A1530),
          Color(0xFF10102B),
          Color(0xFF061426),
        ],
        stops: [0.0, 0.36, 0.72, 1.0],
      ).createShader(rect);
    canvas.drawRect(rect, base);

    void glow(Offset center, double radius, Color color, double opacity) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withOpacity(opacity),
            color.withOpacity(opacity * 0.38),
            color.withOpacity(0),
          ],
          stops: const [0, 0.55, 1],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }

    // Large moving light fields.
    glow(
      Offset(size.width * (0.12 + 0.18 * math.sin(phase)), size.height * 0.28),
      size.width * 0.48,
      const Color(0xFF087BFF),
      0.34,
    );
    glow(
      Offset(size.width * (0.88 - 0.17 * math.sin(phase + 1.1)), size.height * 0.68),
      size.width * 0.50,
      const Color(0xFF873CFF),
      0.30,
    );
    glow(
      Offset(size.width * (0.48 + 0.16 * math.cos(phase * 0.8)), size.height * 0.98),
      size.width * 0.42,
      const Color(0xFF00C8E8),
      0.22,
    );

    // Flowing career-path curves with travelling light pulses.
    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.16 + i * 0.18);
      final drift = math.sin(phase * 1.15 + i) * size.height * 0.075;
      final path = Path()
        ..moveTo(-size.width * 0.08, y + drift)
        ..cubicTo(
          size.width * 0.22, y - size.height * 0.20 - drift,
          size.width * 0.62, y + size.height * 0.19 + drift,
          size.width * 1.08, y - drift * 0.4,
        );
      final linePaint = Paint()
        ..shader = LinearGradient(
          colors: [
            const Color(0xFF16BFFF).withOpacity(0.04),
            const Color(0xFF27C7FF).withOpacity(0.52),
            const Color(0xFF9C6BFF).withOpacity(0.42),
            const Color(0xFF16BFFF).withOpacity(0.04),
          ],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = i == 2 ? 2.4 : 1.5;
      canvas.drawPath(path, linePaint);

      final t = (progress * 1.35 + i * 0.21) % 1.0;
      final point = Offset(
        -size.width * 0.08 + size.width * 1.16 * t,
        y + math.sin(t * math.pi * 2 + i) * size.height * 0.10,
      );
      glow(point, 34, const Color(0xFF22C8FF), 0.52);
      canvas.drawCircle(point, 4.2, Paint()..color = Colors.white.withOpacity(0.96));
    }

    // Connected nodes form a technology / career network.
    final nodes = <Offset>[
      Offset(size.width * 0.08, size.height * 0.20),
      Offset(size.width * (0.28 + 0.035 * math.sin(phase)), size.height * 0.42),
      Offset(size.width * (0.52 + 0.03 * math.cos(phase + 1)), size.height * 0.22),
      Offset(size.width * (0.74 + 0.035 * math.sin(phase + 2)), size.height * 0.49),
      Offset(size.width * 0.94, size.height * 0.25),
      Offset(size.width * 0.16, size.height * 0.82),
      Offset(size.width * (0.49 + 0.03 * math.cos(phase)), size.height * 0.88),
      Offset(size.width * 0.84, size.height * 0.80),
    ];
    const links = <List<int>>[
      [0, 1], [1, 2], [2, 3], [3, 4], [1, 5],
      [1, 6], [2, 6], [3, 6], [3, 7], [6, 7],
    ];
    final connector = Paint()
      ..color = const Color(0xFF42CFFF).withOpacity(0.30)
      ..strokeWidth = 1.35
      ..style = PaintingStyle.stroke;
    for (final link in links) {
      canvas.drawLine(nodes[link[0]], nodes[link[1]], connector);
    }
    for (var i = 0; i < nodes.length; i++) {
      final pulse = 4.5 + 3.0 * (0.5 + 0.5 * math.sin(phase * 2 + i));
      glow(nodes[i], 27, const Color(0xFF28BFFF), 0.48);
      canvas.drawCircle(nodes[i], pulse, Paint()..color = const Color(0xFF8BEAFF));
      canvas.drawCircle(nodes[i], 2.1, Paint()..color = Colors.white);
    }

    // Bright, clearly visible floating career icons.
    const symbols = <IconData>[
      Icons.school_rounded,
      Icons.work_outline_rounded,
      Icons.rocket_launch_rounded,
      Icons.trending_up_rounded,
      Icons.code_rounded,
      Icons.workspace_premium_rounded,
      Icons.psychology_rounded,
      Icons.lightbulb_rounded,
    ];
    final anchors = <Offset>[
      Offset(size.width * 0.12, size.height * 0.53),
      Offset(size.width * 0.91, size.height * 0.43),
      Offset(size.width * 0.69, size.height * 0.86),
      Offset(size.width * 0.39, size.height * 0.68),
      Offset(size.width * 0.53, size.height * 0.34),
      Offset(size.width * 0.22, size.height * 0.91),
      Offset(size.width * 0.80, size.height * 0.17),
      Offset(size.width * 0.04, size.height * 0.72),
    ];
    for (var i = 0; i < symbols.length; i++) {
      final angle = phase * 1.15 + i * (math.pi * 2 / symbols.length);
      final center = anchors[i] +
          Offset(math.cos(angle) * 25, math.sin(angle * 0.9) * 30);
      final color = i.isEven
          ? const Color(0xFF42D7FF)
          : const Color(0xFFB18AFF);

      glow(center, 52, color, 0.48);
      final iconPainter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(symbols[i].codePoint),
          style: TextStyle(
            fontSize: 46,
            fontFamily: symbols[i].fontFamily,
            package: symbols[i].fontPackage,
            color: color.withOpacity(0.92),
            shadows: [
              Shadow(color: color.withOpacity(0.9), blurRadius: 22),
              Shadow(color: color.withOpacity(0.65), blurRadius: 38),
            ],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      iconPainter.paint(
        canvas,
        center - Offset(iconPainter.width / 2, iconPainter.height / 2),
      );
    }

    // Fine star-like particles add depth without clutter.
    for (var i = 0; i < 34; i++) {
      final x = ((i * 97.0 + progress * size.width * (0.35 + (i % 3) * 0.12)) %
              (size.width + 20)) -
          10;
      final y = (i * 53.0) % (size.height + 1);
      final radius = 1.0 + (i % 3) * 0.55;
      canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()..color = const Color(0xFFBDEEFF).withOpacity(0.35 + (i % 4) * 0.12),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CareerPathBackgroundPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _DashboardHeroOrb extends StatefulWidget {
  const _DashboardHeroOrb();

  @override
  State<_DashboardHeroOrb> createState() => _DashboardHeroOrbState();
}

class _DashboardHeroOrbState extends State<_DashboardHeroOrb> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final lift = 8 * (0.5 - (_controller.value - 0.5).abs());
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..setEntry(3, 2, 0.002)..translate(0.0, -lift)..rotateY((_controller.value - 0.5) * 0.16),
          child: child,
        );
      },
      child: Container(
        width: 104,
        height: 104,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(colors: [Color(0xFFB9D2FF), Color(0xFF6C8FFF), Color(0xFF9B8CFF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: const [BoxShadow(color: Color(0x667EA0FF), blurRadius: 28, spreadRadius: 3)],
          border: Border.all(color: Colors.white.withOpacity(0.55), width: 2),
        ),
        child: const Icon(Icons.rocket_launch_rounded, size: 52, color: Colors.white),
      ),
    );
  }
}

class _DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardStatCard({required this.title, required this.value, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _DashboardMotionCard(
      onTap: onTap,
      child: Card(
        color: const Color(0xE6102A50),
        elevation: 10,
        shadowColor: const Color(0x8832BFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0x6648CFFF), width: 1.1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: color, size: 25)),
            const SizedBox(height: 18),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            Text(title, style: const TextStyle(color: Color(0xFFB9CBE5), fontSize: 12)),
          ]),
        ),
      ),
    );
  }
}

class _DashboardActionCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  const _DashboardActionCard({required this.title, required this.description, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: _DashboardMotionCard(
        onTap: onTap,
        child: Card(
          color: const Color(0xE6102A50),
          elevation: 10,
          shadowColor: const Color(0x8832BFFF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0x6648CFFF), width: 1.1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon, size: 30, color: const Color(0xFF58D9FF)),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              const SizedBox(height: 6),
              Text(description, style: const TextStyle(color: Color(0xFFB9CBE5), fontSize: 13)),
              const SizedBox(height: 12),
              const Row(mainAxisSize: MainAxisSize.min, children: [Text('Open section', style: TextStyle(color: Color(0xFF65DFFF), fontSize: 12, fontWeight: FontWeight.bold)), SizedBox(width: 5), Icon(Icons.arrow_forward_rounded, size: 15, color: Color(0xFF65DFFF))]),
            ]),
          ),
        ),
      ),
    );
  }
}

class _DashboardMotionCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _DashboardMotionCard({
    required this.child,
    required this.onTap,
  });

  @override
  State<_DashboardMotionCard> createState() => _DashboardMotionCardState();
}

class _DashboardMotionCardState extends State<_DashboardMotionCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat(reverse: true);

  bool _hovered = false;
  bool _pressed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedBuilder(
          animation: _controller,
          child: Material(
            color: Colors.transparent,
            child: widget.child,
          ),
          builder: (context, child) {
            final bob = (_controller.value - 0.5) * 2.0;
            final lift = _hovered ? -7.0 : bob;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              transformAlignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0018)
                ..translate(0.0, _pressed ? -2.0 : lift)
                ..rotateX(_hovered ? 0.045 : 0.0)
                ..rotateY(_hovered ? -0.045 : 0.0)
                ..scale(_pressed ? 0.985 : 1.0),
              child: child,
            );
          },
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

  void _openDetails(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF0B1D38),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0x8845CFFF)),
        ),
        title: Text(
          career.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                career.description,
                style: const TextStyle(
                  color: Color(0xFFD5E7FF),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _CareerInfoPill(label: 'Salary', value: career.salary),
                  _CareerInfoPill(label: 'Demand', value: career.demand),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Skills to develop',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: career.skills
                    .map(
                      (skill) => Chip(
                        label: Text(
                          skill,
                          style: const TextStyle(
                            color: Color(0xFFEAF8FF),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        backgroundColor: const Color(0xFF173B68),
                        side: const BorderSide(color: Color(0xFF36BDEB)),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Close',
              style: TextStyle(color: Color(0xFF67DFFF)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetails(context),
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
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.trending_up_rounded,
                    color: Color(0xFF48DCC0),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                career.description,
                style: const TextStyle(color: Color(0xFFD0DDF0)),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 20,
                runSpacing: 8,
                children: [
                  Text(
                    'Salary: ${career.salary}',
                    style: const TextStyle(color: Color(0xFFEAF4FF)),
                  ),
                  Text(
                    'Demand: ${career.demand}',
                    style: const TextStyle(color: Color(0xFFEAF4FF)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'Required Skills',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: career.skills.map((skill) {
                  return Chip(
                    label: Text(
                      skill,
                      style: const TextStyle(
                        color: Color(0xFFEAF8FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: const Color(0xFF173B68),
                    side: const BorderSide(color: Color(0x8845CFFF)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Tap to view career details',
                    style: TextStyle(
                      color: Color(0xFF67DFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: Color(0xFF67DFFF),
                    size: 16,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CareerInfoPill extends StatelessWidget {
  final String label;
  final String value;

  const _CareerInfoPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFF12365C),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x6645CFFF)),
      ),
      child: Text(
        '$label: $value',
        style: const TextStyle(
          color: Color(0xFFEAF8FF),
          fontWeight: FontWeight.w600,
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
                              color: Color(0xFF6EF0B5),
                              size: 17,
                            ),
                            label: Text(
                              skill,
                              style: const TextStyle(
                                color: Color(0xFFE8FFF5),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: const Color(0xFF123D3B),
                            side: const BorderSide(color: Color(0xFF38BFA0)),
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
                              color: Color(0xFFFFA3B1),
                              size: 17,
                            ),
                            label: Text(
                              skill,
                              style: const TextStyle(
                                color: Color(0xFFFFE8ED),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor: const Color(0xFF4A2038),
                            side: const BorderSide(color: Color(0xFFE879A4)),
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
  final ValueChanged<int> onNavigate;

  const CareerToolsPage({super.key, required this.onNavigate});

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
          ...tools.asMap().entries.map(
            (entry) {
              final tool = entry.value;
              const destinationIndexes = [4, 2, 3, 6];
              return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                onTap: () => onNavigate(destinationIndexes[entry.key]),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF67E8F9), size: 17),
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
            );
            },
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
                    style: const TextStyle(color: Color(0xFFD0DDF0)),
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

      // Build education rows only when the user has entered information.
      // Table columns: Qualification, Institution, Year and Score.
      final educationRows = <List<String>>[];

      final btechInstitution = [
        btechCollegeController.text.trim(),
        btechUniversityController.text.trim(),
      ].where((value) => value.isNotEmpty).join(' | ');
      final btechQualification = btechBranchController.text.trim().isEmpty
          ? 'B.Tech'
          : 'B.Tech (${btechBranchController.text.trim()})';

      if (btechInstitution.isNotEmpty ||
          btechYearController.text.trim().isNotEmpty ||
          btechCgpaController.text.trim().isNotEmpty ||
          btechBranchController.text.trim().isNotEmpty) {
        educationRows.add([
          btechQualification,
          btechInstitution.isEmpty ? '—' : btechInstitution,
          btechYearController.text.trim().isEmpty
              ? '—'
              : btechYearController.text.trim(),
          btechCgpaController.text.trim().isEmpty
              ? '—'
              : btechCgpaController.text.trim(),
        ]);
      }

      final intermediateInstitution = [
        intermediateCollegeController.text.trim(),
        intermediateBoardController.text.trim(),
        intermediateGroupController.text.trim(),
      ].where((value) => value.isNotEmpty).join(' | ');

      if (intermediateInstitution.isNotEmpty ||
          intermediateYearController.text.trim().isNotEmpty ||
          intermediatePercentageController.text.trim().isNotEmpty) {
        educationRows.add([
          'Intermediate',
          intermediateInstitution.isEmpty ? '—' : intermediateInstitution,
          intermediateYearController.text.trim().isEmpty
              ? '—'
              : intermediateYearController.text.trim(),
          intermediatePercentageController.text.trim().isEmpty
              ? '—'
              : intermediatePercentageController.text.trim(),
        ]);
      }

      final tenthInstitution = [
        tenthSchoolController.text.trim(),
        tenthBoardController.text.trim(),
      ].where((value) => value.isNotEmpty).join(' | ');

      if (tenthInstitution.isNotEmpty ||
          tenthYearController.text.trim().isNotEmpty ||
          tenthPercentageController.text.trim().isNotEmpty) {
        educationRows.add([
          '10th Standard',
          tenthInstitution.isEmpty ? '—' : tenthInstitution,
          tenthYearController.text.trim().isEmpty
              ? '—'
              : tenthYearController.text.trim(),
          tenthPercentageController.text.trim().isEmpty
              ? '—'
              : tenthPercentageController.text.trim(),
        ]);
      }

      pw.Widget sectionHeading(String heading) {
        return pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 7),
          child: pw.Text(
            heading.toUpperCase(),
            style: pw.TextStyle(
              fontSize: 13,
              fontWeight: pw.FontWeight.bold,
              color: pdf.PdfColors.blue900,
            ),
          ),
        );
      }

      pw.Widget bodyText(String value) {
        return pw.Text(
          value,
          style: const pw.TextStyle(fontSize: 9.5, lineSpacing: 3),
        );
      }

      pw.Widget bulletList(String value) {
        final lines = getLines(value);
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: lines
              .map(
                (line) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 3),
                  child: pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('•  ', style: const pw.TextStyle(fontSize: 9.5)),
                      pw.Expanded(child: bodyText(line)),
                    ],
                  ),
                ),
              )
              .toList(),
        );
      }

      document.addPage(
        pw.MultiPage(
          pageFormat: pdf.PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(38, 36, 38, 36),
          build: (context) => [
            pw.Text(
              fullNameController.text.trim().toUpperCase(),
              style: pw.TextStyle(
                fontSize: 25,
                fontWeight: pw.FontWeight.bold,
                color: pdf.PdfColors.blue900,
              ),
            ),
            pw.SizedBox(height: 7),
            if (contactDetails.isNotEmpty)
              pw.Text(
                contactDetails,
                style: const pw.TextStyle(fontSize: 9),
              ),
            if (address.isNotEmpty) ...[
              pw.SizedBox(height: 4),
              pw.Text(address, style: const pw.TextStyle(fontSize: 9)),
            ],
            pw.SizedBox(height: 16),

            if (summaryController.text.trim().isNotEmpty) ...[
              sectionHeading('Professional Summary'),
              bodyText(summaryController.text.trim()),
              pw.SizedBox(height: 14),
            ],

            if (educationRows.isNotEmpty) ...[
              sectionHeading('Education'),
              pw.Table(
                border: pw.TableBorder.all(
                  color: pdf.PdfColors.blueGrey200,
                  width: 0.6,
                ),
                columnWidths: {
                  0: const pw.FlexColumnWidth(1.15),
                  1: const pw.FlexColumnWidth(2.5),
                  2: const pw.FlexColumnWidth(0.9),
                  3: const pw.FlexColumnWidth(1.0),
                },
                children: [
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(
                      color: pdf.PdfColor.fromInt(0xFF172554),
                    ),
                    children: [
                      'Qualification',
                      'Institution',
                      'Year',
                      'Score',
                    ].map(
                      (heading) => pw.Padding(
                        padding: const pw.EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 8,
                        ),
                        child: pw.Text(
                          heading,
                          style: pw.TextStyle(
                            color: pdf.PdfColors.white,
                            fontSize: 8.5,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ),
                    ).toList(),
                  ),
                  ...educationRows.asMap().entries.map((entry) {
                    final rowIndex = entry.key;
                    final row = entry.value;
                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: rowIndex.isEven
                            ? pdf.PdfColors.grey100
                            : pdf.PdfColors.white,
                      ),
                      children: row.map(
                        (value) => pw.Padding(
                          padding: const pw.EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 8,
                          ),
                          child: pw.Text(
                            value,
                            style: const pw.TextStyle(fontSize: 8),
                          ),
                        ),
                      ).toList(),
                    );
                  }),
                ],
              ),
              pw.SizedBox(height: 14),
            ],

            if (educationController.text.trim().isNotEmpty) ...[
              sectionHeading('Other Education'),
              bodyText(educationController.text.trim()),
              pw.SizedBox(height: 14),
            ],

            if (skillsController.text.trim().isNotEmpty) ...[
              sectionHeading('Technical Skills'),
              bulletList(skillsController.text),
              pw.SizedBox(height: 14),
            ],
            if (projectsController.text.trim().isNotEmpty) ...[
              sectionHeading('Projects'),
              bodyText(projectsController.text.trim()),
              pw.SizedBox(height: 14),
            ],
            if (experienceController.text.trim().isNotEmpty) ...[
              sectionHeading('Experience / Internships'),
              bodyText(experienceController.text.trim()),
              pw.SizedBox(height: 14),
            ],
            if (certificationsController.text.trim().isNotEmpty) ...[
              sectionHeading('Certifications'),
              bulletList(certificationsController.text),
              pw.SizedBox(height: 14),
            ],
            if (linksController.text.trim().isNotEmpty) ...[
              sectionHeading('Professional Links'),
              bulletList(linksController.text),
              pw.SizedBox(height: 14),
            ],
            if (languagesController.text.trim().isNotEmpty) ...[
              sectionHeading('Languages'),
              bulletList(languagesController.text),
              pw.SizedBox(height: 14),
            ],
            if (achievementsController.text.trim().isNotEmpty) ...[
              sectionHeading('Achievements'),
              bulletList(achievementsController.text),
              pw.SizedBox(height: 14),
            ],
            if (hobbiesController.text.trim().isNotEmpty) ...[
              sectionHeading('Interests & Hobbies'),
              bulletList(hobbiesController.text),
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