import 'package:material_ui/material_ui.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.bgColor = Colors.white,
    this.textColor = Colors.black,
  });

  final String text;
  final Color bgColor;
  final Color? textColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12), // Corner radius size
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.w500),
          ),
          child: Text(text, style: TextStyle(fontSize: 20, color: textColor)),
        ),
      ),
    );
  }
}
