import 'package:flutter/material.dart';

class DemoCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final String routeName;

  const DemoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.routeName,
  });

  @override
  State<DemoCard> createState() => _DemoCardState();
}

class _DemoCardState extends State<DemoCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isInteractive = _isHovered || _isPressed;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          Navigator.pushNamed(context, widget.routeName);
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: isInteractive ? 1.04 : 1.00,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isInteractive
                    ? [const Color(0xFF1E3A5F), const Color(0xFF172A45)]
                    : [const Color(0xFF172A45), const Color(0xFF0F1B29)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isInteractive
                    ? theme.colorScheme.secondary.withOpacity(0.8)
                    : const Color(0xFF233554).withOpacity(0.5),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isInteractive
                      ? theme.colorScheme.secondary.withOpacity(0.2)
                      : Colors.black.withOpacity(0.3),
                  blurRadius: isInteractive ? 20 : 10,
                  spreadRadius: isInteractive ? 2 : 0,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Animated Icon container with subtle glow
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isInteractive
                              ? theme.colorScheme.primary.withOpacity(0.2)
                              : const Color(0xFF0A192F),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isInteractive
                                ? theme.colorScheme.secondary.withOpacity(0.4)
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          widget.icon,
                          color: isInteractive
                              ? theme.colorScheme.secondary
                              : theme.colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      // Arrow indicator showing navigability
                      AnimatedOpacity(
                        opacity: isInteractive ? 1.0 : 0.3,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: theme.colorScheme.secondary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: isInteractive
                          ? Colors.white
                          : theme.colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.description,
                    style: theme.textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
