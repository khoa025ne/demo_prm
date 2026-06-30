import 'package:flutter/material.dart';

class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({super.key});

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  int _currentStateIndex = 0;

  final List<Map<String, dynamic>> _states = [
    {
      'width': 150.0,
      'height': 150.0,
      'color': const Color(0xFF00E5FF), // Cyan Accent
      'borderRadius': BorderRadius.circular(20.0),
      'alignment': Alignment.centerLeft,
      'title': 'Trạng thái A: Hộp bo góc xanh Cyan',
    },
    {
      'width': 220.0,
      'height': 150.0,
      'color': const Color(0xFF0175C2), // Flutter Blue
      'borderRadius': BorderRadius.circular(50.0),
      'alignment': Alignment.center,
      'title': 'Trạng thái B: Hình nhộng xanh dương',
    },
    {
      'width': 180.0,
      'height': 220.0,
      'color': const Color(0xFFE040FB), // Magenta/Purple
      'borderRadius': BorderRadius.circular(8.0),
      'alignment': Alignment.centerRight,
      'title': 'Trạng thái C: Hình chữ nhật tím',
    }
  ];

  void _nextState() {
    setState(() {
      _currentStateIndex = (_currentStateIndex + 1) % _states.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentState = _states[_currentStateIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hoạt Ảnh Ngầm Định'),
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
                              'Khái Niệm AnimatedContainer',
                              style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Flutter tự động tạo hoạt ảnh khi các thuộc tính thay đổi.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Bằng cách dùng AnimatedContainer, các thay đổi về kích thước, màu sắc và vị trí sẽ diễn ra mượt mà trong khoảng thời gian xác định mà không cần bộ điều khiển thủ công.',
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
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F1B29),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFF233554), width: 1.5),
                  ),
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Text(
                          currentState['title'] as String,
                          key: ValueKey<int>(_currentStateIndex),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Stack(
                          children: [
                            AnimatedAlign(
                              alignment: currentState['alignment'] as Alignment,
                              duration: const Duration(milliseconds: 800),
                              curve: Curves.fastOutSlowIn,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 800),
                                curve: Curves.fastOutSlowIn,
                                width: currentState['width'] as double,
                                height: currentState['height'] as double,
                                decoration: BoxDecoration(
                                  color: currentState['color'] as Color,
                                  borderRadius: currentState['borderRadius'] as BorderRadius,
                                  boxShadow: [
                                    BoxShadow(
                                      color: (currentState['color'] as Color).withOpacity(0.4),
                                      blurRadius: 20,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.touch_app_rounded,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 3. Nút điều khiển
              ElevatedButton.icon(
                onPressed: _nextState,
                icon: const Icon(Icons.play_arrow_rounded, size: 24),
                label: const Text('Bắt Đầu Chuyển Động'),
                style: theme.elevatedButtonTheme.style?.copyWith(
                  overlayColor: WidgetStateProperty.all(
                    theme.colorScheme.secondary.withOpacity(0.2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
