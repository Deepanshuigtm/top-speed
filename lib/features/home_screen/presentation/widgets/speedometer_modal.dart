import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../../../core/theme/app_theme.dart';

/// Shows the GPS speedometer as a draggable bottom sheet.
void showSpeedometerModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _SpeedometerSheet(),
  );
}

// ─── Bottom sheet shell ────────────────────────────────────────────────────────
class _SpeedometerSheet extends StatelessWidget {
  const _SpeedometerSheet();

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.of(context).size.height;
    return Container(
      height: screenH * 0.78,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.backgroundStart, AppColors.backgroundEnd],
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        border: Border(
          top: BorderSide(color: AppColors.glassBorder, width: 1),
          left: BorderSide(color: AppColors.glassBorder, width: 1),
          right: BorderSide(color: AppColors.glassBorder, width: 1),
        ),
      ),
      child: Column(
        children: [
          // Drag handle
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.glassBorder,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Title row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                const SizedBox(width: 36),
                Expanded(
                  child: Text(
                    'Live Speed',
                    textAlign: TextAlign.center,
                    style: AppTheme.displayTitle,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.glassBackground,
                      border: Border.all(color: AppColors.glassBorder),
                    ),
                    child: const Icon(Icons.close,
                        color: AppColors.textSecondary, size: 18),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Speedometer content
          const Expanded(child: _SpeedometerBody()),
        ],
      ),
    );
  }
}

// ─── Stateful speedometer with GPS logic ─────────────────────────────────────
class _SpeedometerBody extends StatefulWidget {
  const _SpeedometerBody();

  @override
  State<_SpeedometerBody> createState() => _SpeedometerBodyState();
}

class _SpeedometerBodyState extends State<_SpeedometerBody> {
  double _speedKmH = 0.0;
  String _statusMessage = 'Acquiring GPS signal…';
  bool _hasError = false;
  String? _actionLabel;
  VoidCallback? _onAction;
  StreamSubscription<Position>? _positionStream;

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  Future<void> _startTracking() async {
    // Cancel any existing stream before restarting
    await _positionStream?.cancel();
    _positionStream = null;

    // Reset any previous error state
    setState(() {
      _hasError = false;
      _actionLabel = null;
      _onAction = null;
      _statusMessage = 'Acquiring GPS signal…';
    });

    // 1 — Location service enabled?
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _setError(
        'Location services are disabled.\nPlease enable GPS to use this feature.',
        actionLabel: 'Open Location Settings',
        onAction: () async {
          await Geolocator.openLocationSettings();
          // Retry after user returns from settings
          await _startTracking();
        },
      );
      return;
    }

    // 2 — Permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      _setError(
        'Location permission permanently denied.\nGrant it in App Settings.',
        actionLabel: 'Open App Settings',
        onAction: () async {
          await Geolocator.openAppSettings();
          await _startTracking();
        },
      );
      return;
    }
    if (permission == LocationPermission.denied) {
      _setError(
        'Location permission denied.\nTap retry to request again.',
        actionLabel: 'Retry',
        onAction: _startTracking,
      );
      return;
    }

    setState(() {
      _statusMessage = 'GPS locked — tracking…';
      _actionLabel = null;
      _onAction = null;
    });

    // 3 — Subscribe to GPS stream with platform-specific continuous settings
    // Android: updates every 500 ms regardless of distance
    // iOS: updates on every available fix (distanceFilter: 0)
    final locationSettings = Platform.isAndroid
        ? AndroidSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 0,
            intervalDuration: const Duration(milliseconds: 500),
          )
        : AppleSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 0,
            activityType: ActivityType.automotiveNavigation,
            pauseLocationUpdatesAutomatically: false,
          );

    _positionStream = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position position) {
      double raw = position.speed < 0 ? 0 : position.speed;
      if (raw < 0.5) raw = 0.0;
      setState(() {
        _speedKmH = raw * 3.6;
        _statusMessage = 'GPS locked — tracking…';
        _hasError = false;
        _actionLabel = null;
        _onAction = null;
      });
    }, onError: (_) {
      _setError(
        'GPS signal lost. Move outdoors.',
        actionLabel: 'Retry',
        onAction: _startTracking,
      );
    });
  }

  void _setError(String msg,
      {String? actionLabel, VoidCallback? onAction}) {
    if (!mounted) return;
    setState(() {
      _hasError = true;
      _statusMessage = msg;
      _actionLabel = actionLabel;
      _onAction = onAction;
    });
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // ── Gauge ──────────────────────────────────────────────────────────
          Expanded(
            flex: 7,
            child: _buildGauge(),
          ),
          // ── Stats row ──────────────────────────────────────────────────────
          _buildStatsRow(),
          const SizedBox(height: 12),
          // ── Status chip ────────────────────────────────────────────────────
          _buildStatusChip(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildGauge() {
    return SfRadialGauge(
      enableLoadingAnimation: true,
      axes: <RadialAxis>[
        RadialAxis(
          minimum: 0,
          maximum: 240,
          startAngle: 150,
          endAngle: 30,
          radiusFactor: 0.9,
          // Axis track
          axisLineStyle: const AxisLineStyle(
            thickness: 0.12,
            thicknessUnit: GaugeSizeUnit.factor,
            color: Color(0x26FFFFFF),
          ),
          majorTickStyle: const MajorTickStyle(
            length: 0.08,
            lengthUnit: GaugeSizeUnit.factor,
            color: AppColors.glassBorder,
            thickness: 2,
          ),
          minorTickStyle: const MinorTickStyle(
            length: 0.04,
            lengthUnit: GaugeSizeUnit.factor,
            color: AppColors.glassBackground,
            thickness: 1,
          ),
          minorTicksPerInterval: 4,
          interval: 40,
          axisLabelStyle: const GaugeTextStyle(
            color: AppColors.textBarInactive,
            fontSize: 12,
          ),
          // Colour bands — green / amber / red, matching dark palette
          ranges: <GaugeRange>[
            GaugeRange(
              startValue: 0,
              endValue: 80,
              startWidth: 0.12,
              endWidth: 0.12,
              sizeUnit: GaugeSizeUnit.factor,
              gradient: const SweepGradient(colors: [
                Color(0xFF34D399), // emerald-400
                Color(0xFF10B981), // emerald-500
              ]),
            ),
            GaugeRange(
              startValue: 80,
              endValue: 140,
              startWidth: 0.12,
              endWidth: 0.12,
              sizeUnit: GaugeSizeUnit.factor,
              gradient: const SweepGradient(colors: [
                Color(0xFFFBBF24), // amber-400
                Color(0xFFF59E0B), // amber-500
              ]),
            ),
            GaugeRange(
              startValue: 140,
              endValue: 240,
              startWidth: 0.12,
              endWidth: 0.12,
              sizeUnit: GaugeSizeUnit.factor,
              gradient: const SweepGradient(colors: [
                Color(0xFFF87171), // red-400
                Color(0xFFEF4444), // red-500
              ]),
            ),
          ],
          // Needle
          pointers: <GaugePointer>[
            NeedlePointer(
              value: _speedKmH,
              enableAnimation: true,
              animationType: AnimationType.easeOutBack,
              animationDuration: 300,
              needleLength: 0.72,
              lengthUnit: GaugeSizeUnit.factor,
              needleStartWidth: 0,
              needleEndWidth: 3,
              needleColor: Colors.white,
              knobStyle: const KnobStyle(
                color: Colors.white,
                sizeUnit: GaugeSizeUnit.factor,
                knobRadius: 0.06,
                borderColor: AppColors.glassBorder,
                borderWidth: 0.02,
              ),
              tailStyle: const TailStyle(
                color: AppColors.glassBorder,
                lengthUnit: GaugeSizeUnit.factor,
                length: 0.12,
                width: 2,
              ),
            ),
          ],
          // Centre annotation — speed readout
          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
              angle: 90,
              positionFactor: 0.72,
              widget: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.glassBackground,
                      borderRadius: BorderRadius.circular(16),
                      border:
                          Border.all(color: AppColors.glassBorder, width: 1),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _speedKmH.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'km/h',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textBarInactive,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    final mph = (_speedKmH * 0.621371).toStringAsFixed(1);
    final mps = (_speedKmH / 3.6).toStringAsFixed(2);
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.glassBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.glassBorder, width: 1),
          ),
          padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatCell(label: 'MPH', value: mph),
              Container(
                  width: 1, height: 32, color: AppColors.chartDivider),
              _StatCell(label: 'm/s', value: mps),
              Container(
                  width: 1, height: 32, color: AppColors.chartDivider),
              _StatCell(
                  label: 'MAX',
                  value: '—',
                  valueColor: AppColors.textAmber),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    final color = _hasError
        ? const Color(0xFFF87171)
        : _speedKmH > 0
            ? const Color(0xFF34D399)
            : AppColors.textBarInactive;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: color.withValues(alpha: 0.6),
                      blurRadius: 6,
                      spreadRadius: 1),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                _statusMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        // Action button — only shown on error states
        if (_hasError && _actionLabel != null && _onAction != null) ...[
          const SizedBox(height: 14),
          GestureDetector(
            onTap: _onAction,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0x1AFFFFFF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.glassBorder, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.open_in_new_rounded,
                      color: Colors.white, size: 15),
                  const SizedBox(width: 8),
                  Text(
                    _actionLabel!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Stat cell widget ─────────────────────────────────────────────────────────
class _StatCell extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _StatCell({
    required this.label,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: valueColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textBarInactive,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
