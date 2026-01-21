import 'package:flutter/material.dart';

class LiveStatusIndicator extends StatefulWidget {
  final bool isLive;
  final DateTime? lastUpdated;
  final VoidCallback? onRefresh;

  const LiveStatusIndicator({
    super.key,
    required this.isLive,
    this.lastUpdated,
    this.onRefresh,
  });

  @override
  State<LiveStatusIndicator> createState() => _LiveStatusIndicatorState();
}

class _LiveStatusIndicatorState extends State<LiveStatusIndicator>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    if (widget.isLive) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(LiveStatusIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLive != oldWidget.isLive) {
      if (widget.isLive) {
        _pulseController.repeat(reverse: true);
      } else {
        _pulseController.stop();
      }
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  String _getTimeAgo() {
    if (widget.lastUpdated == null) return 'نەزانراو';

    final now = DateTime.now();
    final difference = now.difference(widget.lastUpdated!);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds} چرکە پێش ئێستا';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} خولەک پێش ئێستا';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} کاتژمێر پێش ئێستا';
    } else {
      return '${difference.inDays} ڕۆژ پێش ئێستا';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onRefresh,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: widget.isLive
              ? Colors.green.withOpacity(0.2)
              : Colors.orange.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.isLive ? Colors.green : Colors.orange,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // نیشاندەری پەیڤەیی
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.isLive
                        ? Colors.green.withOpacity(
                            0.5 + (_pulseAnimation.value * 0.5),
                          )
                        : Colors.orange,
                  ),
                );
              },
            ),
            const SizedBox(width: 6),

            // نووسین
            Text(
              widget.isLive ? 'زیندوو' : 'بەردەست نیە',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: widget.isLive ? Colors.green : Colors.orange,
              ),
            ),

            const SizedBox(width: 8),

            // کاتی نوێکردنەوە
            if (widget.lastUpdated != null) ...[
              Icon(Icons.access_time, size: 12, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                _getTimeAgo(),
                style: const TextStyle(fontSize: 10, color: Colors.white70),
              ),
            ],

            // دوگمەی نوێکردنەوە
            if (widget.onRefresh != null) ...[
              const SizedBox(width: 8),
              Icon(Icons.refresh, size: 16, color: Colors.white70),
            ],
          ],
        ),
      ),
    );
  }
}
