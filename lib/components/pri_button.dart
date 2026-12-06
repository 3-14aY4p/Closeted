import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class PrimaryButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget child;
  final Size? size;
  final double? radius;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.size,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: size,
        elevation: 0,
        backgroundColor: primaryColor,
        foregroundColor: backgroundColor,
        side: BorderSide(
          color: onPressed != null ? primaryColor : Colors.transparent,
          width: 2,
        ),
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: .circular(radius ?? 12)),
      ),
      child: child,
    );
  }
}
