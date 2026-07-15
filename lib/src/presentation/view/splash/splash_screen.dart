import 'dart:convert';
import 'dart:async';
import 'dart:math' as math;

import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

final Map<String, Uint8List> _embeddedSvgCache = {};

Future<void> preloadEmbeddedSvgAssets(Iterable<String> assets) async {
  for (final asset in assets) {
    if (_embeddedSvgCache.containsKey(asset)) continue;
    final svg = await rootBundle.loadString(asset);
    final match = RegExp(
      r'(?:xlink:href|href)="data:image/[^;]+;base64,([^\"]+)"',
    ).firstMatch(svg);
    if (match == null) {
      throw FormatException('No embedded image found in $asset');
    }
    _embeddedSvgCache[asset] = base64Decode(match.group(1)!);
  }
}

class EmbeddedSvgAsset extends StatefulWidget {
  const EmbeddedSvgAsset(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  State<EmbeddedSvgAsset> createState() => _EmbeddedSvgAssetState();
}

class _EmbeddedSvgAssetState extends State<EmbeddedSvgAsset> {
  late final Future<Uint8List> _bytes = _loadImage();

  Future<Uint8List> _loadImage() async {
    await preloadEmbeddedSvgAssets([widget.asset]);
    return _embeddedSvgCache[widget.asset]!;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: _bytes,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return SizedBox(width: widget.width, height: widget.height);
        }
        return Image.memory(
          snapshot.data!,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
          gaplessPlayback: true,
        );
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _floatController;
  late final Timer _navigationTimer;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..forward();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
    _navigationTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) Get.offNamed<void>(AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _navigationTimer.cancel();
    _introController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  double _progress(double start, double end, Curve curve) {
    return CurvedAnimation(
      parent: _introController,
      curve: Interval(start, end, curve: curve),
    ).value;
  }

  Widget _animatedFood({
    required String asset,
    required double width,
    required Offset entrance,
    required double start,
    required double end,
    required Curve curve,
    double rotation = 0,
    double floatAmount = 5,
    double phase = 0,
  }) {
    return AnimatedBuilder(
      animation: Listenable.merge([_introController, _floatController]),
      builder: (context, child) {
        final progress = _progress(start, end, curve);
        final float =
            math.sin((_floatController.value * math.pi * 2) + phase) *
            floatAmount *
            progress;
        return Opacity(
          opacity: progress.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(
              entrance.dx * (1 - progress),
              entrance.dy * (1 - progress) + float,
            ),
            child: Transform.rotate(
              angle: rotation * (1 - progress),
              child: child,
            ),
          ),
        );
      },
      child: EmbeddedSvgAsset(asset, width: width),
    );
  }

  Widget _animatedLogo(double unit) {
    return AnimatedBuilder(
      animation: _introController,
      builder: (context, child) {
        final scale = _progress(0.27, 0.57, Curves.elasticOut);
        final shine = _progress(0.55, 0.78, Curves.easeInOutCubic);
        return Opacity(
          opacity: scale.clamp(0, 1),
          child: Transform.scale(
            scale: scale,
            child: SizedBox(
              width: 205 * unit,
              height: 205 * unit,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const EmbeddedSvgAsset(appLogo),
                  ClipRect(
                    child: Transform.translate(
                      offset: Offset((-250 + (500 * shine)) * unit, 0),
                      child: Transform.rotate(
                        angle: -0.25,
                        child: Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: 25 * unit,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withValues(alpha: 0),
                                  Colors.white.withValues(alpha: 0.32),
                                  Colors.white.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _animatedTagline(double unit) {
    return AnimatedBuilder(
      animation: _introController,
      builder: (context, child) {
        final progress = _progress(0.58, 0.76, Curves.easeOutCubic);
        return Opacity(
          opacity: progress.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - progress)),
            child: child,
          ),
        );
      },
      child: Text(
        'Delicious Food Delivered Fast',
        style: TextStyle(
          color: Colors.white,
          fontSize: 10 * unit,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final unit = size.width.clamp(320.0, 430.0) / 390;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        systemNavigationBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SizedBox.expand(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                right: -52 * unit,
                top: -62 * unit,
                child: _animatedFood(
                  asset: splashTopPizza,
                  width: 245 * unit,
                  entrance: Offset(210 * unit, -190 * unit),
                  start: 0,
                  end: 0.28,
                  curve: Curves.easeOutCubic,
                  rotation: 0.38,
                  phase: 0.4,
                ),
              ),
              Positioned(
                left: -24 * unit,
                top: size.height * 0.20,
                child: _animatedFood(
                  asset: splashBurger,
                  width: 118 * unit,
                  entrance: Offset(-180 * unit, 0),
                  start: 0.08,
                  end: 0.37,
                  curve: Curves.elasticOut,
                  floatAmount: 4,
                  phase: 1.8,
                ),
              ),
              Positioned(
                left: -92 * unit,
                bottom: size.height * 0.17,
                child: _animatedFood(
                  asset: splashBottomPizza,
                  width: 225 * unit,
                  entrance: Offset(-190 * unit, 160 * unit),
                  start: 0.03,
                  end: 0.31,
                  curve: Curves.easeOutCubic,
                  rotation: -0.34,
                  phase: 3.2,
                ),
              ),
              Positioned(
                right: -25 * unit,
                bottom: -8 * unit,
                child: _animatedFood(
                  asset: splashSandwich,
                  width: 160 * unit,
                  entrance: Offset(150 * unit, 200 * unit),
                  start: 0.14,
                  end: 0.42,
                  curve: Curves.easeOutBack,
                  floatAmount: 4,
                  phase: 4.6,
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _animatedLogo(unit),
                    Transform.translate(
                      offset: Offset(0, -34 * unit),
                      child: _animatedTagline(unit),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
