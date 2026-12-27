import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/unit_controller.dart';

const double minAlarmRadiusMeters = 100.0;
const double sliderMaxRadiusMeters = 15000.0;

/// Earth's half-circumference (~20,000 km) — no two points on Earth are farther
/// apart, so this acts as an effectively unlimited ceiling while keeping map
/// rendering and geodesic math finite.
const double maxCustomRadiusMeters = 20000000.0;

/// Piecewise slider stops from 100 m up to 15 km:
/// - 100 m to 1 km in 100 m steps (fine control for walking / city stops)
/// - 1.25 km to 3 km in 250 m steps
/// - 3.5 km to 15 km in 500 m steps
final List<double> radiusSliderStops = List<double>.unmodifiable(<double>[
  for (var m = 100; m <= 1000; m += 100) m.toDouble(),
  for (var m = 1250; m <= 3000; m += 250) m.toDouble(),
  for (var m = 3500; m <= 15000; m += 500) m.toDouble(),
]);

/// Maps [meters] in `[minAlarmRadiusMeters, sliderMaxRadiusMeters]` onto the
/// slider's `[0, radiusSliderStops.length - 1]` index space, interpolating
/// linearly between adjacent stops so custom values inside the slider range stay
/// accurately positioned until dragged.
double radiusToSliderPosition(double meters) {
  final clamped = meters.clamp(minAlarmRadiusMeters, sliderMaxRadiusMeters);
  for (var i = 0; i < radiusSliderStops.length - 1; i++) {
    final low = radiusSliderStops[i];
    final high = radiusSliderStops[i + 1];
    if (clamped <= high) {
      return i + (clamped - low) / (high - low);
    }
  }
  return (radiusSliderStops.length - 1).toDouble();
}

/// Converts a slider [position] back to the nearest discrete stop in metres.
double sliderPositionToRadius(double position) {
  final index = position.round().clamp(0, radiusSliderStops.length - 1);
  return radiusSliderStops[index];
}

/// Dialog for entering any custom trigger radius of at least 100 m (330 ft /
/// 0.07 mi) with no practical upper cap, up to 2 decimal places for km/mi and
/// whole numbers for m/ft.
Future<double?> showCustomRadiusDialog(
  BuildContext context, {
  required double currentMeters,
  required DistanceUnit unit,
}) {
  return showDialog<double>(
    context: context,
    builder: (context) => _CustomRadiusDialog(
      currentMeters: currentMeters,
      unit: unit,
    ),
  );
}

class _CustomRadiusDialog extends StatefulWidget {
  const _CustomRadiusDialog({
    required this.currentMeters,
    required this.unit,
  });

  final double currentMeters;
  final DistanceUnit unit;

  @override
  State<_CustomRadiusDialog> createState() => _CustomRadiusDialogState();
}

class _CustomRadiusDialogState extends State<_CustomRadiusDialog> {
  static final _decimalFilter =
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}$'));
  static final _integerFilter = FilteringTextInputFormatter.digitsOnly;

  late bool _useLargeUnit;
  late double _backingMeters = widget.currentMeters;
  bool _userEdited = false;
  late final TextEditingController _controller;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _useLargeUnit = widget.unit == DistanceUnit.miles
        ? widget.currentMeters >= 400
        : widget.currentMeters >= 1000;
    _controller = TextEditingController(text: _formatForInput(_backingMeters));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _largeUnitLabel => widget.unit == DistanceUnit.miles ? 'mi' : 'km';
  String get _smallUnitLabel => widget.unit == DistanceUnit.miles ? 'ft' : 'm';

  String _formatForInput(double metres) {
    if (widget.unit == DistanceUnit.miles && !_useLargeUnit) {
      // Match formatRadiusWithUnit's 10-ft rounding at the 100 m floor (330 ft)
      // so the pre-filled value never contradicts the helper range.
      final feet = metres <= minAlarmRadiusMeters + 0.5
          ? 330
          : (metres * feetPerMetre).round();
      return '$feet';
    }
    if (!_useLargeUnit) {
      return metres.round().toString();
    }
    if (widget.unit == DistanceUnit.miles &&
        metres <= minAlarmRadiusMeters + 0.5) {
      // 100 m is ~0.062 mi, which rounds down to 0.06 mi (~96.6 m, below floor).
      // Pre-fill 0.07 mi (~112.7 m) so switching ft -> mi never produces an
      // unsubmittable value.
      return '0.07';
    }
    final value = widget.unit == DistanceUnit.miles
        ? metres / metresPerMile
        : metres / 1000;
    final fixed = value.toStringAsFixed(2);
    if (fixed.endsWith('.00')) return value.round().toString();
    if (fixed.endsWith('0')) return value.toStringAsFixed(1);
    return fixed;
  }

  double? _parseToMeters(String raw) {
    final parsed = double.tryParse(raw.trim());
    if (parsed == null || !parsed.isFinite || parsed <= 0) return null;
    return switch ((widget.unit, _useLargeUnit)) {
      (DistanceUnit.km, true) => parsed * 1000,
      (DistanceUnit.km, false) => parsed,
      (DistanceUnit.miles, true) => parsed * metresPerMile,
      (DistanceUnit.miles, false) => parsed / feetPerMetre,
    };
  }

  void _switchUnit(bool useLarge) {
    if (_useLargeUnit == useLarge) return;
    if (_userEdited) {
      final typedMeters = _parseToMeters(_controller.text);
      if (typedMeters != null) _backingMeters = typedMeters;
    }
    setState(() {
      _useLargeUnit = useLarge;
      _userEdited = false;
      _controller.text = _formatForInput(_backingMeters);
      _errorText = null;
    });
  }

  void _submit() {
    final meters = _userEdited ? _parseToMeters(_controller.text) : _backingMeters;
    if (meters == null) {
      setState(() => _errorText = 'Enter a valid number.');
      return;
    }
    // Allow conversion tolerance at 330 ft (~100.58 m).
    if (meters < minAlarmRadiusMeters - 1.0) {
      final minHint = widget.unit == DistanceUnit.miles
          ? 'Must be at least 330 ft (0.07 mi).'
          : 'Must be at least 100 m (0.1 km).';
      setState(() => _errorText = minHint);
      return;
    }
    if (meters > maxCustomRadiusMeters) {
      final maxHint = widget.unit == DistanceUnit.miles
          ? 'Maximum is 12,427 mi (half Earth\'s circumference).'
          : 'Maximum is 20,000 km (half Earth\'s circumference).';
      setState(() => _errorText = maxHint);
      return;
    }
    Navigator.of(context).pop(
      meters.clamp(minAlarmRadiusMeters, maxCustomRadiusMeters),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unitSuffix = _useLargeUnit ? _largeUnitLabel : _smallUnitLabel;
    final helper = switch ((widget.unit, _useLargeUnit)) {
      (DistanceUnit.miles, true) => 'Min 0.07 mi · any distance (up to 2 decimals)',
      (DistanceUnit.miles, false) => 'Min 330 ft · any distance (whole feet)',
      (DistanceUnit.km, true) => 'Min 0.1 km · any distance (up to 2 decimals)',
      (DistanceUnit.km, false) => 'Min 100 m · any distance (whole metres)',
    };

    return AlertDialog(
      title: const Text('Custom radius'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(_smallUnitLabel)),
              ButtonSegment(value: true, label: Text(_largeUnitLabel)),
            ],
            selected: {_useLargeUnit},
            showSelectedIcon: false,
            onSelectionChanged: (sel) => _switchUnit(sel.first),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: TextInputType.numberWithOptions(decimal: _useLargeUnit),
            inputFormatters: [_useLargeUnit ? _decimalFilter : _integerFilter],
            textInputAction: TextInputAction.done,
            style: const TextStyle(fontFeatures: [FontFeature.tabularFigures()]),
            onChanged: (_) {
              _userEdited = true;
              if (_errorText != null) setState(() => _errorText = null);
            },
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Radius',
              suffixText: unitSuffix,
              helperText: helper,
              errorText: _errorText,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
