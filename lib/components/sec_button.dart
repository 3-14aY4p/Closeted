import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class SecondaryButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget child;
  final Size? size;
  final double? radius;

  const SecondaryButton({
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
        backgroundColor: secondaryColor,
        foregroundColor: backgroundColor,
        side: BorderSide(
          color: onPressed != null ? secondaryColor : Colors.transparent,
          width: 2,
        ),
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: .circular(radius ?? 12)),
      ),
      child: child,
    );
  }
}
