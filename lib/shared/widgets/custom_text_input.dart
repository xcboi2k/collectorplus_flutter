import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CustomTextInput extends StatefulWidget {
  final String? label;
  final String? hintText;
  final TextEditingController controller;
  final bool isPassword;
  final bool isMobileNumber;
  final String? measurementText;
  final String? statusText;
  final bool hasStatus;
  final TextInputType keyboardType;

  /// IMPORTANT: this is your validator (like Formik/Yup)
  final String? Function(String?)? validator;

  const CustomTextInput({
    super.key,
    required this.controller,
    this.label,
    this.hintText,
    this.isPassword = false,
    this.isMobileNumber = false,
    this.measurementText,
    this.statusText,
    this.hasStatus = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<CustomTextInput> createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // LABEL
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              widget.label!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF232323),
              ),
            ),
          ),

        // FORM FIELD (IMPORTANT PART)
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPassword ? _obscurePassword : false,
          validator: widget.validator,

          decoration: InputDecoration(
            hintText: widget.hintText,

            // Container-like styling
            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 14,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppColors.primary100,
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red),
            ),

            prefixIcon: widget.isMobileNumber
                ? const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: Center(child: Text('+')),
                  )
                : null,

            suffixIcon: _buildSuffix(),
          ),
        ),

        // STATUS TEXT (extra custom UI like your RN version)
        if (widget.hasStatus && widget.statusText != null)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              widget.statusText!,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.red,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget? _buildSuffix() {
    if (widget.isPassword) {
      return IconButton(
        icon: Icon(
          _obscurePassword ? Icons.visibility_off : Icons.visibility,
          color: AppColors.primary100,
        ),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      );
    }

    if (widget.measurementText != null) {
      return Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Center(child: Text(widget.measurementText!)),
      );
    }

    return null;
  }
}
