import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../di/map_injector.dart';
import '../../domain/entities/map_location.dart';
import '../bloc/map_bloc.dart';
import '../bloc/map_event.dart';
import '../bloc/map_state.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MapInjector.mapBloc()..add(const LoadMapLocations()),
      child: Scaffold(
        backgroundColor: AppColors.mapBgColor,
        body: Column(
          children: [
            _buildStatusBar(),
            _buildHeader(context),
            const Expanded(child: _MapContent()),
          ],
        ),
      ),
    );
  }

  // ─── Status bar (matches HTML status bar) ────────────────────────────────
  Widget _buildStatusBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('9:41', style: AppTheme.mapStatusBarText),
          const Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 14, color: Colors.black),
              SizedBox(width: 4),
              Icon(Icons.wifi_rounded, size: 14, color: Colors.black),
              SizedBox(width: 6),
              _BatteryIcon(),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Header (back button + centered title) ────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.mapHeaderBorder),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          // Back button — blue chevron matching HTML
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded, size: 28),
            color: AppColors.mapBackColor,
            onPressed: () => Navigator.maybePop(context),
          ),
          // Centered title — flex-1 text-center
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 48),
              child: Text(
                'Global Locations Map Dashboard',
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mapNavTitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Map content area ─────────────────────────────────────────────────────────
class _MapContent extends StatelessWidget {
  const _MapContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Stack(
        children: [
          // World map + pins (centred)
          Center(
            child: BlocBuilder<MapBloc, MapState>(
              builder: (context, state) {
                final locations = state is MapLoaded
                    ? state.locations
                    : const <MapLocation>[];
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final mapW = constraints.maxWidth;
                    final mapH = mapW / 2.0; // 2 : 1 aspect ratio
                    return SizedBox(
                      width: mapW,
                      height: mapH,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // ── World map ──────────────────────────────────
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _WorldMapPainter(),
                            ),
                          ),
                          // ── Pins ───────────────────────────────────────
                          ...locations.map((loc) => Positioned(
                                left: loc.fx * mapW - 16,
                                top: loc.fy * mapH - 16,
                                child: _MapPin(icon: loc.icon),
                              )),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // Zoom controls — absolute bottom-left (matches HTML)
          const Positioned(
            bottom: 40,
            left: 8,
            child: _ZoomControls(),
          ),
        ],
      ),
    );
  }
}

// ─── Map pin — yellow circle + dark icon ─────────────────────────────────────
class _MapPin extends StatelessWidget {
  final IconData icon;
  const _MapPin({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.mapPinBg,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.mapPinBorderColor, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: 16, color: AppColors.mapPinIconColor),
    );
  }
}

// ─── Zoom controls — white rounded card ──────────────────────────────────────
class _ZoomControls extends StatelessWidget {
  const _ZoomControls();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Plus button ────────────────────────────────────────
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppColors.mapZoomDivider),
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.mapZoomPlusBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          '+',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w300,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // ── Minus button ───────────────────────────────────────
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {},
                child: SizedBox(
                  width: 56,
                  height: 56,
                  child: Center(
                    child: Container(
                      width: 20,
                      height: 2,
                      decoration: BoxDecoration(
                        color: AppColors.mapZoomMinusBar,
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Custom battery icon (matches HTML exactly) ───────────────────────────────
class _BatteryIcon extends StatelessWidget {
  const _BatteryIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 12,
      child: Stack(
        children: [
          // Outer shell
          Positioned(
            left: 0,
            top: 0,
            right: 2,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.black.withValues(alpha: 0.3), width: 1),
                borderRadius: BorderRadius.circular(2),
              ),
              padding: const EdgeInsets.all(1),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 0.8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
            ),
          ),
          // Cap on the right
          Positioned(
            right: 0,
            top: 4,
            child: Container(
              width: 2,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(1)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── World Map CustomPainter ──────────────────────────────────────────────────
// Draws simplified but recognizable continent shapes on a 2:1 canvas.
// All coordinate pairs are normalized (0.0 – 1.0); they are scaled to the
// actual canvas size at paint time.
class _WorldMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ocean background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()..color = AppColors.mapOceanFill,
    );

    final fill = Paint()
      ..color = AppColors.mapLandFill
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = AppColors.mapLandBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    void draw(Path p) {
      canvas.drawPath(p, fill);
      canvas.drawPath(p, stroke);
    }

    draw(_greenland(w, h));
    draw(_northAmerica(w, h));
    draw(_southAmerica(w, h));
    draw(_europe(w, h));
    draw(_africa(w, h));
    draw(_asia(w, h));
    draw(_australia(w, h));
    draw(_newZealand(w, h));
    draw(_japan(w, h));
    draw(_madagascar(w, h));
  }

  // ── Helper: build a closed polygon from normalized point list ──────────────
  Path _poly(List<List<double>> pts, double w, double h) {
    final path = Path();
    path.moveTo(pts[0][0] * w, pts[0][1] * h);
    for (int i = 1; i < pts.length; i++) {
      path.lineTo(pts[i][0] * w, pts[i][1] * h);
    }
    path.close();
    return path;
  }

  // ── Continent outlines (normalized coordinates for 2:1 map) ───────────────

  Path _greenland(double w, double h) => _poly([
        [0.32, 0.06], [0.38, 0.03], [0.44, 0.07], [0.44, 0.15],
        [0.39, 0.18], [0.33, 0.16], [0.29, 0.12], [0.30, 0.08],
      ], w, h);

  Path _northAmerica(double w, double h) => _poly([
        [0.08, 0.22], [0.11, 0.13], [0.14, 0.09], [0.20, 0.09],
        [0.27, 0.10], [0.35, 0.16], [0.38, 0.24], [0.40, 0.32],
        [0.37, 0.40], [0.33, 0.46], [0.29, 0.51], [0.26, 0.55],
        [0.23, 0.53], [0.19, 0.50], [0.15, 0.49], [0.13, 0.51],
        [0.16, 0.45], [0.13, 0.43], [0.10, 0.39], [0.09, 0.32],
        [0.07, 0.26],
      ], w, h);

  Path _southAmerica(double w, double h) => _poly([
        [0.23, 0.57], [0.28, 0.54], [0.35, 0.56], [0.40, 0.61],
        [0.41, 0.68], [0.38, 0.77], [0.34, 0.85], [0.30, 0.91],
        [0.25, 0.88], [0.22, 0.80], [0.20, 0.70], [0.21, 0.61],
      ], w, h);

  Path _europe(double w, double h) => _poly([
        [0.46, 0.18], [0.49, 0.13], [0.54, 0.11], [0.59, 0.13],
        [0.62, 0.19], [0.61, 0.26], [0.57, 0.31], [0.54, 0.35],
        [0.51, 0.31], [0.48, 0.27], [0.46, 0.22],
      ], w, h);

  Path _africa(double w, double h) => _poly([
        [0.47, 0.39], [0.52, 0.34], [0.59, 0.34], [0.63, 0.40],
        [0.65, 0.49], [0.63, 0.59], [0.59, 0.69], [0.55, 0.78],
        [0.50, 0.81], [0.46, 0.75], [0.43, 0.64], [0.43, 0.53],
        [0.45, 0.45],
      ], w, h);

  Path _asia(double w, double h) => _poly([
        [0.57, 0.14], [0.64, 0.10], [0.74, 0.09], [0.85, 0.12],
        [0.94, 0.17], [0.98, 0.24], [0.97, 0.33], [0.92, 0.41],
        [0.87, 0.47], [0.82, 0.53], [0.77, 0.57], [0.74, 0.54],
        [0.71, 0.57], [0.68, 0.54], [0.65, 0.52], [0.63, 0.56],
        [0.61, 0.53], [0.64, 0.47], [0.62, 0.42], [0.60, 0.38],
        [0.61, 0.34], [0.59, 0.30], [0.56, 0.25], [0.55, 0.18],
      ], w, h);

  Path _australia(double w, double h) => _poly([
        [0.79, 0.59], [0.84, 0.55], [0.91, 0.56], [0.94, 0.60],
        [0.94, 0.70], [0.90, 0.78], [0.84, 0.81], [0.79, 0.76],
        [0.77, 0.67], [0.78, 0.61],
      ], w, h);

  Path _newZealand(double w, double h) => _poly([
        [0.95, 0.72], [0.97, 0.70], [0.98, 0.74], [0.96, 0.78],
        [0.94, 0.76],
      ], w, h);

  Path _japan(double w, double h) => _poly([
        [0.88, 0.27], [0.90, 0.25], [0.91, 0.29], [0.89, 0.34],
        [0.87, 0.33], [0.87, 0.28],
      ], w, h);

  Path _madagascar(double w, double h) => _poly([
        [0.58, 0.63], [0.60, 0.61], [0.61, 0.65], [0.60, 0.72],
        [0.58, 0.71],
      ], w, h);

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
