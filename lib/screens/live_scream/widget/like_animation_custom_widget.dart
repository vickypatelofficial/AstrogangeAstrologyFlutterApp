import 'dart:math';
import 'package:flutter/material.dart';

class LiveLikeAnimation extends StatefulWidget {
  const LiveLikeAnimation({super.key});

  @override
  State<LiveLikeAnimation> createState() => LiveLikeAnimationState();
}

class LiveLikeAnimationState extends State<LiveLikeAnimation> {
  final List<_HeartData> _hearts = [];

  void addHeart() {
    final random = Random();
    setState(() {
      _hearts.add(_HeartData(
        key: UniqueKey(),
        left: random.nextDouble() * 100, // thoda random side me
        color: Colors.primaries[random.nextInt(Colors.primaries.length)],
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150, // constraint fix
      height: 300, // constraint fix
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // Like Button
          Positioned(
            bottom: 10,
            child: GestureDetector(
              onTap: addHeart,
              child: const Icon(
                Icons.favorite,
                color: Colors.pink,
                size: 36,
              ),
            ),
          ),

          // Hearts Floating Animation
          ..._hearts.map((heart) => _FloatingHeart(
                key: heart.key,
                left: heart.left,
                color: heart.color,
                onComplete: () {
                  setState(() => _hearts.remove(heart));
                },
              )),
        ],
      ),
    );
  }
}

class _HeartData {
  final Key key;
  final double left;
  final Color color;
  _HeartData({required this.key, required this.left, required this.color});
}

class _FloatingHeart extends StatefulWidget {
  final double left;
  final Color color;
  final VoidCallback onComplete;

  const _FloatingHeart({
    super.key,
    required this.left,
    required this.color,
    required this.onComplete,
  });

  @override
  State<_FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<_FloatingHeart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          bottom: 40 + (_animation.value * 200),
          left: widget.left,
          child: Opacity(
            opacity: 1 - _animation.value,
            child: Icon(Icons.favorite, color: widget.color, size: 28),
          ),
        );
      },
    );
  }
}
