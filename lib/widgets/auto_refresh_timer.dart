import 'dart:async';

import 'package:flutter/material.dart';

class AutoRefreshTimer extends StatefulWidget {
  final Duration refreshInterval;
  final VoidCallback onRefresh;
  final bool isEnabled;

  const AutoRefreshTimer({
    super.key,
    required this.refreshInterval,
    required this.onRefresh,
    this.isEnabled = true,
  });

  @override
  State<AutoRefreshTimer> createState() => _AutoRefreshTimerState();
}

class _AutoRefreshTimerState extends State<AutoRefreshTimer>
    with TickerProviderStateMixin {
  Timer? _refreshTimer;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  int _secondsRemaining = 0;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: widget.refreshInterval,
      vsync: this,
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.linear),
    );

    _secondsRemaining = widget.refreshInterval.inSeconds;
    _startTimer();
  }

  @override
  void didUpdateWidget(AutoRefreshTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isEnabled != oldWidget.isEnabled) {
      if (widget.isEnabled) {
        _startTimer();
      } else {
        _stopTimer();
      }
    }
  }

  void _startTimer() {
    if (!widget.isEnabled) return;

    _refreshTimer?.cancel();
    _progressController.reset();
    _secondsRemaining = widget.refreshInterval.inSeconds;

    _progressController.forward();

    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      setState(() {
        _secondsRemaining--;
      });

      if (_secondsRemaining <= 0) {
        widget.onRefresh();
        _secondsRemaining = widget.refreshInterval.inSeconds;
        _progressController.reset();
        _progressController.forward();
      }
    });
  }

  void _stopTimer() {
    _refreshTimer?.cancel();
    _progressController.stop();
  }

  void _resetTimer() {
    _stopTimer();
    _startTimer();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onRefresh();
        _resetTimer();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.amber.withOpacity(0.5), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Progress Circle
            SizedBox(
              width: 20,
              height: 20,
              child: AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return CircularProgressIndicator(
                    value: _progressAnimation.value,
                    strokeWidth: 2,
                    backgroundColor: Colors.white.withOpacity(0.3),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
                  );
                },
              ),
            ),

            const SizedBox(width: 8),

            // Timer Text
            Text(
              '$_secondsRemainingچ',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 4),

            // Refresh Icon
            Icon(
              Icons.refresh,
              size: 16,
              color: widget.isEnabled ? Colors.amber : Colors.white54,
            ),
          ],
        ),
      ),
    );
  }
}
