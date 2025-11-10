import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:todolist/widgets/common.dart';

class TextInput extends StatelessWidget {
  const TextInput({
    super.key,
    this.enabled = true,
    this.hintText = 'Placeholder',
    this.keyboardType,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.validator,
    this.inputFormatters,
    this.onChanged,
    this.onTap,
    this.error,
    this.onSaved,
  });
  final bool? enabled;
  final String? hintText;
  final TextInputType? keyboardType;
  final Widget? prefix;
  final Widget? suffix;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? error;
  final void Function(String?)? onSaved;

  OutlineInputBorder _textBorder(Color color, {double width = 0.5}) {
    return OutlineInputBorder(
      borderRadius: allRadius10,
      borderSide: BorderSide(width: width, color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(
        color: enabled == true
            ? const Color(0xFF384048)
            : const Color(0xFFA0B0C0),
        fontSize: 15,
        fontFamily: 'SF Pro Display',
        fontWeight: FontWeight.w400,
      ),
      validator: validator,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      onTap: onTap,
      onSaved: onSaved,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        prefix: prefix,
        suffix: suffix,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(
          color: enabled == true
              ? const Color(0xFFA0B0C0)
              : const Color(0xFF8090A0),
          fontSize: 15,
          fontFamily: 'SF Pro Display',
          fontWeight: FontWeight.w400,
        ),
        error: error,
        // errorText: "Hello",
        errorStyle: const TextStyle(
          color: Color(0xFFEB0084),
          fontSize: 11,
          fontFamily: 'SF Pro Display',
          fontWeight: FontWeight.w400,
        ),
        fillColor: enabled == true
            ? Colors.transparent
            : const Color(0xFFF4F6F8),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        enabledBorder: _textBorder(const Color(0xFFE4E8EC)),
        focusedBorder: _textBorder(primaryColor, width: 1),
        focusedErrorBorder: _textBorder(dangerColor, width: 1),
        errorBorder: _textBorder(dangerColor, width: 1),
        disabledBorder: _textBorder(const Color(0xFFE4E8EC)),
      ),
    );
  }
}
