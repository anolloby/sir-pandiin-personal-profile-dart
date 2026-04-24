import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kienth Salas • Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Inter',
      ),
      home: const SplashScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// Splash Screen
// ─────────────────────────────────────────────
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(3.seconds);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const PortfolioMain(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: 800.ms,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child:
            Text(
                  'Kienth Salas',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 4,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.white.withOpacity(0.15),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(duration: 1200.ms, curve: Curves.easeOut)
                .then()
                .fadeOut(delay: 2000.ms, duration: 800.ms),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Main Portfolio
// ─────────────────────────────────────────────
class PortfolioMain extends StatelessWidget {
  const PortfolioMain({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 800;
            final hPad = isWide ? constraints.maxWidth * 0.1 : 20.0;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    [
                          const _ProfileHeader(),
                          const SizedBox(height: 24),
                          const _AchievementSection(),
                          const SizedBox(height: 24),
                          const _TechStackSection(),
                          const SizedBox(height: 24),
                          const _FocusSection(),
                          const SizedBox(height: 24),
                          const _ContactFooter(),
                          SizedBox(
                            height: MediaQuery.of(context).padding.bottom + 16,
                          ),
                        ]
                        .animate(interval: 80.ms)
                        .fadeIn(duration: 500.ms, curve: Curves.easeOut)
                        .slideY(begin: 0.05, end: 0, curve: Curves.easeOut),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Glass Card
// ─────────────────────────────────────────────
class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const _GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(22);
    final bg = backgroundColor ?? Colors.white.withOpacity(0.05);

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: radius,
            border: Border.all(
              color: Colors.white.withOpacity(0.13),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.02),
                blurRadius: 20,
                spreadRadius: 1,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Profile Header
// ─────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.all(24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 480;

          final avatar = Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.35),
                width: 2,
              ),
              image: const DecorationImage(
                image: AssetImage('assets/my pic.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          );

          final info = Column(
            crossAxisAlignment: compact
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Kienth Salas',
                style: TextStyle(
                  fontSize: compact ? 26 : 34,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Jr. Software Engineer',
                style: TextStyle(
                  fontSize: compact ? 15 : 18,
                  fontWeight: FontWeight.w300,
                  color: Colors.white60,
                ),
              ),
            ],
          );

          if (compact) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [avatar, const SizedBox(height: 14), info],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              avatar,
              const SizedBox(width: 22),
              Expanded(child: info),
            ],
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Achievement Section
// ─────────────────────────────────────────────
class _AchievementSection extends StatelessWidget {
  const _AchievementSection();

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      child: Row(
        children: [
          const Text('🥇', style: TextStyle(fontSize: 30)),
          const SizedBox(width: 8),
          const Text('🏆', style: TextStyle(fontSize: 30)),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'DOST Regional Pitching',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Top Student Presenter',
                  style: TextStyle(fontSize: 15, color: Colors.white54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Tech Stack Section
// ─────────────────────────────────────────────
class _TechStackSection extends StatelessWidget {
  const _TechStackSection();

  static const _items = [
    _TechItem(FontAwesomeIcons.flutter, 'Flutter'),
    _TechItem(FontAwesomeIcons.code, 'Dart'),
    _TechItem(FontAwesomeIcons.js, 'JavaScript'),
    _TechItem(FontAwesomeIcons.react, 'ReactJS'),
    _TechItem(FontAwesomeIcons.html5, 'HTML'),
    _TechItem(FontAwesomeIcons.css3Alt, 'CSS'),
    _TechItem(FontAwesomeIcons.java, 'Java'),
    _TechItem(FontAwesomeIcons.python, 'Python'),
    _TechItem(FontAwesomeIcons.code, 'VS Code'),
    _TechItem(FontAwesomeIcons.robot, 'DeepSeek'),
    _TechItem(FontAwesomeIcons.google, 'Gemini Pro'),
    _TechItem(FontAwesomeIcons.message, 'ChatGPT'),
    _TechItem(FontAwesomeIcons.brain, 'Claude'),
    _TechItem(FontAwesomeIcons.wandMagicSparkles, 'Lovable'),
    _TechItem(FontAwesomeIcons.database, 'Base64/44'),
  ];

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Tech Stack & Tools',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth > 560 ? 5 : 3;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  childAspectRatio: 1.15,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _items.length,
                itemBuilder: (_, i) => _TechChip(item: _items[i]),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TechItem {
  final IconData icon;
  final String label;
  const _TechItem(this.icon, this.label);
}

class _TechChip extends StatefulWidget {
  final _TechItem item;
  const _TechChip({required this.item});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: 200.ms,
        decoration: BoxDecoration(
          color: _hovered
              ? Colors.white.withOpacity(0.08)
              : Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _hovered
                ? Colors.white.withOpacity(0.18)
                : Colors.white.withOpacity(0.07),
          ),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(widget.item.icon, color: Colors.white60, size: 24),
            const SizedBox(height: 8),
            Text(
              widget.item.label,
              style: const TextStyle(color: Colors.white60, fontSize: 11),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Focus Section
// ─────────────────────────────────────────────
class _FocusSection extends StatelessWidget {
  const _FocusSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _GlassCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              FaIcon(
                FontAwesomeIcons.bookOpen,
                color: Colors.cyanAccent,
                size: 20,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Currently studying and mastering Dart & Flutter Development.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _GlassCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              FaIcon(
                FontAwesomeIcons.car,
                color: Colors.orangeAccent,
                size: 20,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Currently Under Development',
                      style: TextStyle(fontSize: 13, color: Colors.white38),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Sakayan App (Ride‑Hailing Application)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Contact Footer
// ─────────────────────────────────────────────
class _ContactFooter extends StatelessWidget {
  const _ContactFooter();

  Future<void> _launchEmail() async {
    final uri = Uri(scheme: 'mailto', path: 'kienthsalas972@gmail.com');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Let's connect!",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w300,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: _launchEmail,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withOpacity(0.18)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  FaIcon(
                    FontAwesomeIcons.envelope,
                    color: Colors.white60,
                    size: 18,
                  ),
                  SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      'kienthsalas972@gmail.com',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
