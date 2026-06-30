import 'package:flutter/material.dart';
import '../widgets/demo_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    // Chi tiết Grid cho các thẻ demo
    final List<Map<String, dynamic>> demoItems = [
      {
        'title': 'Container Hoạt Họa',
        'icon': Icons.widgets_rounded,
        'description': 'Tự động tạo hoạt ảnh cho kích thước, hình dạng, màu sắc và căn lề khi trạng thái thay đổi.',
        'routeName': '/animated-container',
      },
      {
        'title': 'Độ Mờ Hoạt Họa',
        'icon': Icons.blur_on_rounded,
        'description': 'Điều khiển độ hiển thị. Làm mờ dần các thành phần vào hoặc ra khỏi giao diện.',
        'routeName': '/animated-opacity',
      },
      {
        'title': 'Điều Khiển Trực Tiếp',
        'icon': Icons.cached_rounded,
        'description': 'Điều khiển thủ công. Bắt đầu, dừng, lặp lại và đảo ngược các chuyển động.',
        'routeName': '/explicit-animation',
      },
      {
        'title': 'Chuyển Cảnh Hero',
        'icon': Icons.transform_rounded,
        'description': 'Tạo hiệu ứng chuyển cảnh thành phần dùng chung bay giữa các màn hình khác nhau.',
        'routeName': '/hero-animation',
      },
      {
        'title': 'Chuỗi Kết Hợp',
        'icon': Icons.auto_awesome_rounded,
        'description': 'Phối hợp nhiều hiệu ứng thu phóng, vị trí, độ mờ và màu sắc cùng lúc.',
        'routeName': '/combined-animation',
      },
    ];

    return Scaffold(
      body: Stack(
        children: [
          // 1. Hiệu ứng ánh sáng nền (Radial Gradients)
          Positioned(
            top: -size.height * 0.2,
            right: -size.width * 0.1,
            child: Container(
              width: size.width * 0.6,
              height: size.width * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    theme.colorScheme.secondary.withOpacity(0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -size.height * 0.3,
            left: -size.width * 0.2,
            child: Container(
              width: size.width * 0.8,
              height: size.width * 0.8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    theme.colorScheme.primary.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 2. Nội dung chính
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Phần Tiêu đề đầu trang
                SliverPadding(
                  padding: const EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    top: 40.0,
                    bottom: 24.0,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.play_circle_fill_rounded,
                              color: theme.colorScheme.secondary,
                              size: 40,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hoạt Ảnh Flutter',
                                  style: theme.textTheme.headlineLarge,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Các ví dụ tương tác về hoạt ảnh trong Flutter.',
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: theme.textTheme.bodyMedium?.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Color(0xFF233554), thickness: 1.5),
                    ]),
                  ),
                ),

                // Danh sách các thẻ Demo (Responsive Grid/List)
                SliverPadding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 40.0),
                  sliver: SliverLayoutBuilder(
                    builder: (context, constraints) {
                      // Điều chỉnh cột dựa trên chiều rộng (Web vs Mobile)
                      int crossAxisCount = 1;
                      double childAspectRatio = 1.6;

                      if (constraints.crossAxisExtent > 1100) {
                        crossAxisCount = 3;
                        childAspectRatio = 1.35;
                      } else if (constraints.crossAxisExtent > 700) {
                        crossAxisCount = 2;
                        childAspectRatio = 1.45;
                      }

                      return SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: childAspectRatio,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = demoItems[index];
                            return DemoCard(
                              title: item['title']!,
                              icon: item['icon']!,
                              description: item['description']!,
                              routeName: item['routeName']!,
                            );
                          },
                          childCount: demoItems.length,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
