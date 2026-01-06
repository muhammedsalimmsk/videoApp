import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import '../../core/routes/app_routes.dart';
import '../../controllers/streak/streak_controller.dart';
import '../../models/streak_model.dart';

class StreakPage extends StatefulWidget {
  const StreakPage({super.key});

  @override
  State<StreakPage> createState() => _StreakPageState();
}

class _StreakPageState extends State<StreakPage> {
  int? selectedDay;
  final StreakController controller = Get.put(StreakController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9EF1F7),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF00AEB5)),
            );
          }

          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${controller.errorMessage.value}',
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.loadStreaks(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final streakData = controller.streakData.value;
          if (streakData == null || streakData.days.isEmpty) {
            return const Center(child: Text('No streak data available'));
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final size = constraints.biggest;
              final path = buildMainPath(size);
              final points = extractPoints(path, streakData.days.length);

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  /// 🌌 Gemini background icons
                  const Positioned(top: 90, right: 40, child: GeminiIcon()),
                  const Positioned(top: 260, left: 30, child: GeminiIcon()),
                  const Positioned(bottom: 200, right: 50, child: GeminiIcon()),
                  const Positioned(bottom: 120, left: 40, child: GeminiIcon()),

                  /// 🛣️ dotted path
                  Positioned.fill(
                    child: CustomPaint(painter: DottedPathPainter(path)),
                  ),

                  /// 🔵 day nodes ON PATH
                  for (
                    int i = 0;
                    i < streakData.days.length && i < points.length;
                    i++
                  )
                    _buildDayNode(
                      context,
                      day: streakData.days[i],
                      position: points[i],
                      screenSize: size,
                      points: points,
                    ),

                  /// 💬 TopicBubble - appears on top of everything
                  if (selectedDay != null)
                    Builder(
                      builder: (context) {
                        final selectedDayData = streakData.days.firstWhere(
                          (day) => day.dayNumber == selectedDay,
                          orElse: () => streakData.days.first,
                        );
                        final dayIndex = streakData.days.indexOf(
                          selectedDayData,
                        );
                        if (dayIndex >= 0 && dayIndex < points.length) {
                          return _buildTopicBubbleOverlay(
                            selectedDay!,
                            points[dayIndex],
                            size,
                            selectedDayData,
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                ],
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildDayNode(
    BuildContext context, {
    required StreakDay day,
    required Offset position,
    required Size screenSize,
    required List<Offset> points,
  }) {
    const bubbleSize = 68.0;
    final isClickable = day.isCurrent;

    return Positioned(
      left: position.dx - bubbleSize / 2,
      top: position.dy - bubbleSize / 2,
      child: GestureDetector(
        onTap: isClickable
            ? () {
                setState(() {
                  selectedDay = selectedDay == day.dayNumber
                      ? null
                      : day.dayNumber;
                });
              }
            : null,
        child: DayBubble(
          day: day.dayNumber,
          isCompleted: day.isCompleted,
          isCurrent: day.isCurrent,
          isClickable: isClickable,
        ),
      ),
    );
  }

  Widget _buildTopicBubbleOverlay(
    int dayNumber,
    Offset position,
    Size screenSize,
    StreakDay day,
  ) {
    const bubbleSize = 68.0;
    final popupHeight = 80.0 + (day.topic.modules.length * 30.0);
    const popupWidth = 170.0;

    final showAbove = position.dy > popupHeight + 40;
    final bubbleTop = position.dy - bubbleSize / 2;
    final popupTop = showAbove
        ? bubbleTop - popupHeight - 10
        : bubbleTop + bubbleSize + 10;

    return Positioned(
      left: position.dx - popupWidth / 2,
      top: popupTop,
      child: GestureDetector(
        onTap: () {}, // Prevent tap from closing when tapping on bubble
        child: TopicBubble(topic: day.topic),
      ),
    );
  }

  Path buildMainPath(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.5, size.height * 0.92);

    path.cubicTo(
      size.width * 0.9,
      size.height * 0.8,
      size.width * 0.1,
      size.height * 0.65,
      size.width * 0.75,
      size.height * 0.52,
    );

    path.cubicTo(
      size.width * 0.95,
      size.height * 0.38,
      size.width * 0.15,
      size.height * 0.25,
      size.width * 0.6,
      size.height * 0.15,
    );

    path.cubicTo(
      size.width * 0.85,
      size.height * 0.08,
      size.width * 0.4,
      size.height * 0.03,
      size.width * 0.5,
      size.height * 0.02,
    );

    return path;
  }

  List<Offset> extractPoints(Path path, int count) {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    return List.generate(count, (i) {
      final distance = length * (i / (count - 1));
      return metric.getTangentForOffset(distance)!.position;
    });
  }
}

/// 🔵 day circle
class DayBubble extends StatelessWidget {
  final int day;
  final bool isCompleted;
  final bool isCurrent;
  final bool isClickable;

  const DayBubble({
    super.key,
    required this.day,
    this.isCompleted = false,
    this.isCurrent = false,
    this.isClickable = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bubbleColor;
    if (isCompleted) {
      bubbleColor = const Color(0xFF00AEB5); // Teal for completed
    } else if (isCurrent && isClickable) {
      bubbleColor = const Color(0xFF00AEB5); // Teal for current/clickable
    } else {
      bubbleColor = Colors.grey.withOpacity(0.5); // Grey for locked
    }

    return Opacity(
      opacity: isClickable ? 1.0 : 0.6,
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bubbleColor,
          border: isCurrent ? Border.all(color: Colors.white, width: 2) : null,
          boxShadow: [
            BoxShadow(
              color: isClickable ? const Color(0x33000000) : Colors.transparent,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Day",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              Text(
                "$day",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              if (isCompleted)
                const Icon(Icons.check, color: Colors.white, size: 12),
            ],
          ),
        ),
      ),
    );
  }
}

/// 💬 appears on tap ONLY
class TopicBubble extends StatelessWidget {
  final StreakTopic topic;

  const TopicBubble({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Background with tail
        CustomPaint(
          painter: BubblePainter(),
          child: Container(
            width: 170,
            height: 80 + (topic.modules.length * 30).toDouble(),
          ),
        ),
        // Interactive content on top
        Positioned.fill(
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.title,
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(height: 3),
                  // Divider
                  Container(height: 1, color: Colors.white.withOpacity(0.3)),
                  const SizedBox(height: 4),
                  // Module Buttons
                  ...topic.modules.asMap().entries.map((entry) {
                    final index = entry.key;
                    final module = entry.value;
                    return Column(
                      children: [
                        InkWell(
                          onTap: () => Get.toNamed(AppRoutes.subjects),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              module.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                        if (index < topic.modules.length - 1) ...[
                          Container(
                            height: 1,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          const SizedBox(height: 4),
                        ],
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 🛣️ dotted route painter
class DottedPathPainter extends CustomPainter {
  final Path path;
  DottedPathPainter(this.path);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dash = 8.0;
    const gap = 8.0;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + dash), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

/// 🎈 bubble tail
class BubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF00AEB5);

    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height - 12),
      const Radius.circular(16),
    );
    canvas.drawRRect(r, paint);

    final tail = Path();
    tail.moveTo(size.width - 40, size.height - 12);
    tail.lineTo(size.width - 25, size.height);
    tail.lineTo(size.width - 15, size.height - 12);
    canvas.drawPath(tail, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class GeminiIcon extends StatelessWidget {
  const GeminiIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: pi / 4,
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.35),
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}
