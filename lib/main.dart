import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'injection_container.dart' as di;
import 'shared/themes/app_theme.dart';
import 'features/matches/presentation/pages/home_page.dart';

final sl = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await di.init();
  runApp(const WorldCupApp());
}

class WorldCupApp extends StatefulWidget {
  const WorldCupApp({super.key});

  @override
  State<WorldCupApp> createState() => _WorldCupAppState();
}

class _WorldCupAppState extends State<WorldCupApp>
    with SingleTickerProviderStateMixin {
  bool _showSplash = true;
  late final AnimationController _splashController;
  late final Animation<double> _pulseAnim;
  late final Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _splashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );
    _pulseAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.75, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.75), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _splashController, curve: Curves.easeInOut),
    );
    _progressAnim = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _splashController,
        curve: const Interval(0.0, 0.85, curve: Curves.easeInOut),
      ),
    );
    _splashController.forward();

    Future.delayed(const Duration(milliseconds: 4500), () {
      if (mounted) {
        setState(() {
          _showSplash = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _splashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'World Cup 2026',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: _showSplash ? _SplashScreen(
        pulseAnim: _pulseAnim,
        progressAnim: _progressAnim,
        controller: _splashController,
      ) : const HomePage(),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  final Animation<double> pulseAnim;
  final Animation<double> progressAnim;
  final AnimationController controller;

  const _SplashScreen({
    required this.pulseAnim,
    required this.progressAnim,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = screenWidth < 600 ? 120.0 : 160.0;
    final yearSize = screenWidth < 600 ? 64.0 : 96.0;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.2,
                colors: [
                  Color(0x6634466D),
                  Color(0xFF0D1321),
                ],
              ),
            ),
          ),
          Positioned(
            top: -200,
            left: screenWidth / 2 - 500,
            child: Container(
              width: 1000,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primary.withValues(alpha: 0.05),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.08),
                    blurRadius: 120,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: screenWidth / 2 - 400,
            child: Container(
              width: 800,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF34466D).withValues(alpha: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF34466D).withValues(alpha: 0.1),
                    blurRadius: 100,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedBuilder(
                  animation: pulseAnim,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 0.96 + (pulseAnim.value * 0.04),
                      child: Opacity(
                        opacity: 0.6 + (pulseAnim.value * 0.4),
                        child: ShaderMask(
                          shaderCallback: (bounds) {
                            return RadialGradient(
                              center: Alignment.center,
                              radius: 0.8,
                              colors: [
                                AppTheme.primary,
                                AppTheme.primaryContainer,
                                AppTheme.primary.withValues(alpha: 0.4),
                              ],
                            ).createShader(bounds);
                          },
                          child: Icon(
                            Icons.sports_soccer,
                            size: iconSize,
                            color: Colors.white,
                            shadows: [
                              BoxShadow(
                                color: AppTheme.primaryContainer
                                    .withValues(alpha: 0.4),
                                blurRadius: 20,
                              ),
                              BoxShadow(
                                color: AppTheme.primaryContainer
                                    .withValues(alpha: 0.2),
                                blurRadius: 40,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),
                ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      colors: [
                        AppTheme.primary,
                        AppTheme.primaryFixed,
                        AppTheme.primary,
                      ],
                    ).createShader(bounds);
                  },
                  child: Text(
                    'WORLD CUP',
                    style: TextStyle(
                      fontSize: screenWidth < 600 ? 28 : 48,
                      fontWeight: FontWeight.w800,
                      letterSpacing: screenWidth < 600 ? 6 : 10,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: AppTheme.primaryContainer
                              .withValues(alpha: 0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                ShaderMask(
                  shaderCallback: (bounds) {
                    return LinearGradient(
                      colors: [
                        AppTheme.primaryFixed,
                        AppTheme.primary,
                        AppTheme.primaryFixed,
                      ],
                    ).createShader(bounds);
                  },
                  child: Text(
                    '2026',
                    style: TextStyle(
                      fontSize: yearSize,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: AppTheme.primaryContainer
                              .withValues(alpha: 0.5),
                          blurRadius: 30,
                          offset: const Offset(0, 4),
                        ),
                        Shadow(
                          color: AppTheme.primaryContainer
                              .withValues(alpha: 0.2),
                          blurRadius: 60,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth < 600 ? 40 : 80,
                  ),
                  child: AnimatedBuilder(
                    animation: progressAnim,
                    builder: (context, child) {
                      return Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(2),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.05),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x80000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: progressAnim.value,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppTheme.primaryContainer,
                                        AppTheme.primaryFixedDim,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppTheme.primaryContainer
                                            .withValues(alpha: 0.8),
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          AnimatedOpacity(
                            opacity: 0.6 + (pulseAnim.value * 0.4),
                            duration: const Duration(milliseconds: 800),
                            child: Text(
                              'PREPARING STADIUM...',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.4,
                                color: AppTheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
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
