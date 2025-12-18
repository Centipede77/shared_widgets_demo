import 'package:flutter/material.dart';

class AnimatedCounter extends StatefulWidget {
  final int initialValue;
  final int maxValue;
  final Duration animationDuration;
  final Color? primaryColor;

  const AnimatedCounter({
    super.key,
    this.initialValue = 0,
    this.maxValue = 100,
    this.animationDuration = const Duration(milliseconds: 300),
    this.primaryColor,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with TickerProviderStateMixin {
  late int _value;

  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  late final AnimationController _colorController;
  late Animation<Color?> _colorAnimation;

  late final AnimationController _progressController;
  late Animation<double> _progressAnimation;

  Color _baseColor(BuildContext context) =>
      widget.primaryColor ?? Theme.of(context).colorScheme.primary;

  Color _maxColor(BuildContext context) => Theme.of(context).colorScheme.error;

  double _progressFor(int v) {
    if (widget.maxValue <= 0) return 0.0;
    return (v / widget.maxValue).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();

    _value = widget.initialValue.clamp(0, widget.maxValue);

    _scaleController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.18).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeOutBack,
      ),
    );

    _scaleController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _scaleController.reverse();
      }
    });

    _colorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _colorController.value = (_value >= widget.maxValue) ? 1.0 : 0.0;

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    final initialProgress = _progressFor(_value);
    _progressAnimation = Tween<double>(
      begin: initialProgress,
      end: initialProgress,
    ).animate(
      CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeInOutCubic,
      ),
    );

    _progressController.value = 1.0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _colorAnimation = ColorTween(
      begin: _baseColor(context),
      end: _maxColor(context),
    ).animate(
      CurvedAnimation(
        parent: _colorController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _colorController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  void _animateValueChange({
    required int newValue,
    required int oldValue,
  }) {
    _scaleController.forward(from: 0);

    if (newValue >= widget.maxValue) {
      _colorController.forward();
    } else if (oldValue >= widget.maxValue && newValue < widget.maxValue) {
      _colorController.reverse();
    }

    final oldP = _progressFor(oldValue);
    final newP = _progressFor(newValue);

    _progressAnimation = Tween<double>(
      begin: oldP,
      end: newP,
    ).animate(
      CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeInOutCubic,
      ),
    );

    _progressController.forward(from: 0);
  }

  void _inc() {
    if (_value >= widget.maxValue) return;
    final old = _value;
    final next = (_value + 1).clamp(0, widget.maxValue);
    setState(() => _value = next);
    _animateValueChange(newValue: next, oldValue: old);
  }

  void _dec() {
    if (_value <= 0) return;
    final old = _value;
    final next = (_value - 1).clamp(0, widget.maxValue);
    setState(() => _value = next);
    _animateValueChange(newValue: next, oldValue: old);
  }

  @override
  Widget build(BuildContext context) {
    final listenable = Listenable.merge([
      _scaleController,
      _colorController,
      _progressController,
    ]);

    return AnimatedBuilder(
      animation: listenable,
      builder: (context, _) {
        final currentColor = _colorAnimation.value ?? _baseColor(context);
        final progressValue = _progressAnimation.value;

        final atMax = _value >= widget.maxValue;
        final atMin = _value <= 0;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: currentColor.withOpacity(0.35)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progressValue,
                  minHeight: 10,
                  backgroundColor: currentColor.withOpacity(0.12),
                  valueColor: AlwaysStoppedAnimation<Color>(currentColor),
                ),
              ),
              const SizedBox(height: 14),
              Transform.scale(
                scale: _scaleAnimation.value,
                child: Text(
                  '$_value',
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w800,
                    color: currentColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BounceIconButton(
                    icon: Icons.remove,
                    color: currentColor,
                    enabled: !atMin,
                    onTap: _dec,
                  ),
                  const SizedBox(width: 14),
                  BounceIconButton(
                    icon: Icons.add,
                    color: currentColor,
                    enabled: !atMax,
                    onTap: _inc,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                atMax ? "Досягнуто максимум ✅" : "Максимум: ${widget.maxValue}",
                style: TextStyle(
                  color: atMax ? currentColor : Theme.of(context).hintColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BounceIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;
  final Color color;

  const BounceIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.enabled,
    required this.color,
  });

  @override
  State<BounceIconButton> createState() => _BounceIconButtonState();
}

class _BounceIconButtonState extends State<BounceIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _s;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
      reverseDuration: const Duration(milliseconds: 160),
    );

    _s = Tween<double>(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _bounceAndTap() async {
    if (!widget.enabled) return;
    await _c.forward(from: 0);
    await _c.reverse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final opacity = widget.enabled ? 1.0 : 0.4;

    return GestureDetector(
      onTap: _bounceAndTap,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return Transform.scale(
            scale: _s.value,
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.12 * opacity),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: widget.color.withOpacity(0.35 * opacity),
                ),
              ),
              child: Icon(
                widget.icon,
                color: widget.color.withOpacity(opacity),
              ),
            ),
          );
        },
      ),
    );
  }
}
