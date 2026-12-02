import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../strings.dart';

/// Shows a running clock. Re-reads [elapsed] once per second while
/// [running]; the timer belongs to the widget, so it stops with it.
class TimerText extends StatefulWidget {
  const TimerText({
    super.key,
    required this.elapsed,
    required this.running,
    this.style,
  });

  /// Returns the current play time.
  final Duration Function() elapsed;

  final bool running;
  final TextStyle? style;

  @override
  State<TimerText> createState() => _TimerTextState();
}

class _TimerTextState extends State<TimerText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(TimerText old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.running && _timer == null) {
      _timer = Timer.periodic(
          const Duration(seconds: 1), (_) => setState(() {}));
    } else if (!widget.running) {
      _timer?.cancel();
      _timer = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Text(
        Strings.duration(widget.elapsed()),
        key: const ValueKey('timer'),
        style: widget.style,
      );
}
