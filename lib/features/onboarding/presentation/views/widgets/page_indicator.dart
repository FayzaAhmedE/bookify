import 'package:material_ui/material_ui.dart';

class PageDotsIndicator extends StatelessWidget {
  const PageDotsIndicator({
    super.key,
    required this.currentIndex,
  });

  final int currentIndex;

  Widget buildDot(int index) {
    final bool isActive = (index == currentIndex);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 16,
      width: isActive ? 30 : 16,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFF7A45) : Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildDot(0),
        buildDot(1),
        buildDot(2),
      ],
    );
  }
}