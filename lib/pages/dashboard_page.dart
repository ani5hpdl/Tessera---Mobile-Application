import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: AppColors.bg,
      ),
      home: const DashboardScreen(),
    );
  }
}

class AppColors {
  static const bg = Color(0xFFF5F5F3);
  static const dark = Color(0xFF0D0D0D);
  static const grey = Color(0xFF9A9A98);
  static const border = Color(0xFFE6E6E3);
}

// ---------- Dummy data ----------
class Concert {
  final String artist, venue, date, price, image;
  const Concert(this.artist, this.venue, this.date, this.price, this.image);
}

const concerts = [
  Concert(
    'Beyoncé',
    'Accor Arena',
    '22 October, 2025',
    'From \$500',
    'assets/images/dashboard/beyonce.jpg',
  ),
  Concert(
    'Billie Eilish',
    'Accor Arena',
    '22 October, 2025',
    'From \$450',
    'assets/images/dashboard/billie.jpg',
  ),
];

// Change to DateTime.now() for live dates.
final startDate = DateTime(2025, 10, 21);
final selectedDate = DateTime(2025, 10, 22);

// ---------- Screen ----------
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: const [
                SizedBox(height: 12),
                LocationBar(),
                SizedBox(height: 12),
                FilterRow(),
                SizedBox(height: 12),
                Expanded(
                  child: Row(
                    children: [
                      DateRail(),
                      Expanded(child: ConcertList()),
                    ],
                  ),
                ),
              ],
            ),
            const Positioned(left: 0, right: 0, bottom: 8, child: BottomBar()),
          ],
        ),
      ),
    );
  }
}

BoxDecoration pill({Color color = Colors.white}) => BoxDecoration(
  color: color,
  borderRadius: BorderRadius.circular(30),
  border: Border.all(color: color == Colors.white ? AppColors.border : color),
);

const motion = Duration(milliseconds: 280);
const curve = Curves.easeOutCubic;

/// Gently shrinks while pressed and gives a light haptic tick on tap.
class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const Pressable({super.key, required this.child, this.onTap});

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => down = true),
      onTapUp: (_) => setState(() => down = false),
      onTapCancel: () => setState(() => down = false),
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onTap?.call();
      },
      child: AnimatedScale(
        scale: down ? 0.96 : 1,
        duration: const Duration(milliseconds: 120),
        curve: curve,
        child: widget.child,
      ),
    );
  }
}

class LocationBar extends StatelessWidget {
  const LocationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: pill(),
      child: const Row(
        children: [
          Icon(Icons.location_on_outlined, size: 18),
          SizedBox(width: 8),
          Expanded(
            child: Text('Paris, France', style: TextStyle(fontSize: 13)),
          ),
          Icon(Icons.keyboard_arrow_down, size: 20),
        ],
      ),
    );
  }
}

class FilterRow extends StatefulWidget {
  const FilterRow({super.key});

  @override
  State<FilterRow> createState() => _FilterRowState();
}

class _FilterRowState extends State<FilterRow> {
  static const labels = ['Concerts', 'Exhibitions', 'Festivals'];
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Pressable(
            child: Container(
              width: 36,
              decoration: pill(),
              child: const Icon(Icons.tune, size: 17),
            ),
          ),
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Pressable(
                onTap: () => setState(() => selected = i),
                child: AnimatedContainer(
                  duration: motion,
                  curve: curve,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: pill(
                    color: selected == i ? AppColors.dark : Colors.white,
                  ),
                  child: Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: selected == i ? Colors.white : AppColors.dark,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------- Date rail: snapping, pinned month, animated selection ----------
class DateRail extends StatefulWidget {
  const DateRail({super.key});

  @override
  State<DateRail> createState() => _DateRailState();
}

class _DateRailState extends State<DateRail> {
  static const extent = 68.0;
  static const count = 31;
  static const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  final controller = ScrollController();
  DateTime selected = selectedDate;
  int top = 0; // first visible day

  DateTime dayAt(int i) =>
      DateTime(startDate.year, startDate.month, startDate.day + i);

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      final i = (controller.offset / extent).round().clamp(0, count - 1);
      if (i != top) {
        HapticFeedback.selectionClick();
        setState(() => top = i);
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void select(int i) {
    setState(() => selected = dayAt(i));
    final target = ((i - 1) * extent).clamp(
      0.0,
      controller.position.maxScrollExtent,
    );
    controller.animateTo(
      target,
      duration: const Duration(milliseconds: 450),
      curve: curve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final month = months[dayAt(top).month - 1];
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: motion,
            child: Text(
              month,
              key: ValueKey(month),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            // Fades dates softly at the top and bottom edges.
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (rect) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black,
                  Colors.black,
                  Colors.transparent,
                ],
                stops: [0, 0.03, 0.82, 1],
              ).createShader(rect),
              child: ListView.builder(
                controller: controller,
                physics: const SnapPhysics(extent),
                padding: const EdgeInsets.only(top: 6, bottom: 100),
                itemExtent: extent,
                itemCount: count,
                itemBuilder: (_, i) => dayTile(i),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget dayTile(int i) {
    final date = dayAt(i);
    final active = DateUtils.isSameDay(date, selected);
    final label = date.day == 1
        ? months[date.month - 1]
        : days[date.weekday - 1];
    final base = DefaultTextStyle.of(context).style;

    return Center(
      child: Pressable(
        onTap: () => select(i),
        child: SizedBox(
          width: 52,
          height: 62,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: motion,
                style: base.copyWith(
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                  color: active ? AppColors.dark : AppColors.grey,
                ),
                child: Text(label),
              ),
              const SizedBox(height: 5),
              AnimatedContainer(
                duration: motion,
                curve: curve,
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active ? AppColors.dark : AppColors.dark.withAlpha(0),
                ),
                child: AnimatedDefaultTextStyle(
                  duration: motion,
                  style: base.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.dark,
                  ),
                  child: Text('${date.day}'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Makes the list settle exactly on a date after a swipe.
class SnapPhysics extends ScrollPhysics {
  final double extent;
  const SnapPhysics(this.extent, {super.parent});

  @override
  SnapPhysics applyTo(ScrollPhysics? ancestor) =>
      SnapPhysics(extent, parent: buildParent(ancestor));

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    if (position.outOfRange) {
      return super.createBallisticSimulation(position, velocity);
    }
    final tolerance = toleranceFor(position);
    final target =
        (((position.pixels + velocity * 0.15) / extent).round() * extent).clamp(
          position.minScrollExtent,
          position.maxScrollExtent,
        );
    if ((target - position.pixels).abs() < tolerance.distance) return null;
    return ScrollSpringSimulation(
      spring,
      position.pixels,
      target,
      velocity,
      tolerance: tolerance,
    );
  }
}

class ConcertList extends StatelessWidget {
  const ConcertList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(right: 16, bottom: 80),
      itemCount: concerts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 22),
      itemBuilder: (_, i) => ConcertCard(concert: concerts[i]),
    );
  }
}

class ConcertCard extends StatelessWidget {
  final Concert concert;
  const ConcertCard({super.key, required this.concert});

  @override
  Widget build(BuildContext context) {
    const small = TextStyle(fontSize: 10, color: AppColors.grey);
    return Pressable(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 276 / 199,
                  child: Image.asset(
                    concert.image,
                    fit: BoxFit.cover,
                    // Grey box until you add the image file.
                    errorBuilder: (_, __, ___) => const ColoredBox(
                      color: Color(0xFFCFCBC4),
                      child: Icon(Icons.image_outlined, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        color: const Color(0xD9FFFFFF),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        child: Text(
                          concert.price,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    concert.artist,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(concert.venue, style: small),
                      Text(concert.date, style: small),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  // (outline icon, filled icon, label)
  static const items = [
    (Icons.home_outlined, Icons.home_rounded, 'Home'),
    (Icons.explore_outlined, Icons.explore, 'Explore'),
    (Icons.confirmation_number_outlined, Icons.confirmation_number, 'Tickets'),
    (Icons.person_outline, Icons.person, 'Profile'),
  ];
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(34);
    return Center(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: const [
            BoxShadow(
              color: Color(0x24000000),
              blurRadius: 30,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xD9FFFFFF),
                borderRadius: radius,
                border: Border.all(color: const Color(0x14000000)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [for (var i = 0; i < items.length; i++) navItem(i)],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(int i) {
    final (outline, filled, label) = items[i];
    final active = selected == i;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      excludeSemantics: true,
      onTap: () => setState(() => selected = i),
      child: Pressable(
        onTap: () => setState(() => selected = i),
        child: AnimatedContainer(
          duration: motion,
          curve: curve,
          width: active ? 112 : 50,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: active ? AppColors.dark : AppColors.dark.withAlpha(0),
          ),
          // Keeps the label from overflowing while the capsule animates.
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              children: [
                Icon(
                  active ? filled : outline,
                  size: 22,
                  color: active ? Colors.white : AppColors.dark,
                ),
                if (active) ...[
                  const SizedBox(width: 7),
                  Text(
                    label,
                    textScaler: TextScaler.noScaling,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
