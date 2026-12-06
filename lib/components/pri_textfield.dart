import 'package:closeted/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class PrimaryTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String labelText;
  final Widget? prefix;
  final Widget? suffix;
  final bool? obscureText;
  final EdgeInsetsGeometry? padding;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;

  const PrimaryTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText = "",
    this.prefix,
    this.suffix,
    this.obscureText,
    this.padding,
    this.maxLines,
    this.minLines,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(
        color: primaryColor,
        fontSize: 12,
        fontWeight: FontWeight(500),
      ),
      controller: controller,
      obscureText: obscureText ?? false,
      minLines: minLines ?? 1,
      maxLines: maxLines ?? 1,
      maxLength: maxLength,
      autofocus: false,
      decoration: InputDecoration(
        contentPadding: padding ?? .symmetric(vertical: 12, horizontal: 12),

        prefixIcon: prefix,
        suffixIcon: suffix,

        hintText: hintText,
        hintStyle: TextStyle(fontSize: 12, color: tertiaryColor),

        label: labelText.isNotEmpty
            ? Text(
                labelText,
                style: TextStyle(color: secondaryColor, fontSize: 12),
              )
            : null,

        hoverColor: Colors.transparent,

        fillColor: Colors.white,
        filled: true,

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tertiaryColor, width: 1),
          borderRadius: .circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: secondaryColor, width: 1),
          borderRadius: .circular(16),
        ),
      ),
    );
  }
}
