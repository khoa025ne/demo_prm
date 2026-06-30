import 'package:flutter/material.dart';

class CombinedAnimationDemo extends StatefulWidget {
  const CombinedAnimationDemo({super.key});

  @override
  State<CombinedAnimationDemo> createState() => _CombinedAnimationDemoState();
}

class _CombinedAnimationDemoState extends State<CombinedAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.1, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 3.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.85, curve: Curves.easeInOutSine),
      ),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.45, curve: Curves.easeIn),
      ),
    );

    _colorAnimation = ColorTween(
      begin: const Color(0xFFE94057),
      end: const Color(0xFF00E5FF),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.9, curve: Curves.easeInOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: -180.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.75, curve: Curves.elasticOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerSequence() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chuỗi Kết Hợp'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Thẻ giải thích khái niệm
              Card(
                color: theme.cardTheme.color?.withOpacity(0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFF233554), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline_rounded, color: theme.colorScheme.secondary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Khái Niệm Chuỗi Kết Hợp',
                              style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Nhiều hoạt ảnh diễn ra đồng thời và nối tiếp nhau.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Bằng cách ánh xạ các thuộc tính (thu phóng, xoay, vị trí, độ mờ, màu sắc) vào các khoảng thời gian cụ thể của một bộ điều khiển, các chuyển động phức tạp được tạo ra.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // 2. Khu vực trình diễn tương tác
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F1B29),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFF233554), width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value),
                        child: Transform.rotate(
                          angle: _rotationAnimation.value * 2.0 * 3.1415926535,
                          child: Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Opacity(
                              opacity: _opacityAnimation.value,
                              child: Container(
                                width: 160,
                                height: 160,
                                decoration: BoxDecoration(
                                  color: _colorAnimation.value ?? Colors.cyan,
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(36),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.4),
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: (_colorAnimation.value ?? Colors.cyan)
                                          .withOpacity(0.45),
                                      blurRadius: 30,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.auto_awesome_rounded,
                                    color: Colors.white,
                                    size: 70,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 3. Nút điều khiển chạy chuỗi
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final isCompleted = _controller.status == AnimationStatus.completed;
                  return ElevatedButton.icon(
                    onPressed: _triggerSequence,
                    icon: Icon(
                      isCompleted ? Icons.replay_rounded : Icons.play_arrow_rounded,
                      size: 24,
                    ),
                    label: Text(isCompleted ? 'Đặt Lại Chuỗi' : 'Chạy Chuỗi'),
                    style: theme.elevatedButtonTheme.style?.copyWith(
                      backgroundColor: WidgetStateProperty.all(
                        isCompleted ? const Color(0xFF172A45) : theme.colorScheme.primary,
                      ),
                      foregroundColor: WidgetStateProperty.all(
                        isCompleted ? theme.colorScheme.secondary : Colors.white,
                      ),
                      side: WidgetStateProperty.resolveWith((states) {
                        return isCompleted
                            ? const BorderSide(color: Color(0xFF233554), width: 1.5)
                            : null;
                      }),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
