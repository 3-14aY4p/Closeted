import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class LabelTag extends StatelessWidget {
  final String text;
  final double fontSize;
  final EdgeInsets? padding;
  final double? borderRadius;

  const LabelTag({
    super.key,
    required this.text,
    required this.fontSize,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const .symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: tertiaryColor.withAlpha(75),
        borderRadius: .circular(borderRadius ?? 8),
        border: Border.all(color: secondaryColor.withAlpha(120)),
      ),
      child: Text(
        text,
        style: TextStyle(color: primaryColor, fontSize: fontSize),
      ),
    );
  }
}
