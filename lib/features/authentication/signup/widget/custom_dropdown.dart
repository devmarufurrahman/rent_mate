import 'package:flutter/material.dart';
import '../../../../core/common/styles/global_text_style.dart';
import '../../../../core/utils/constants/colors.dart';

class CustomDropdownField extends StatelessWidget {
  final String? label; // optional label above dropdown
  final String? hintText;
  final List<String> items; // dynamic list from backend
  final String? value;
  final Function(String?) onChanged;
  final double borderRadius;
  final Color borderColor;
  final Color? dropdownColor;

  const CustomDropdownField({
    super.key,
    this.label,
    this.hintText,
    required this.items,
    this.value,
    required this.onChanged,
    this.borderRadius = 10,
    this.borderColor = Colors.grey,
    this.dropdownColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 6),
        ],
        DropdownButtonFormField<String>(
          initialValue: (value?.isEmpty == true || !items.contains(value))
              ? null
              : value,
          dropdownColor: dropdownColor,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: getTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
          items: items.isEmpty
              ? null
              : items
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item, style: getTextStyle(fontSize: 14)),
                      ),
                    )
                    .toList(),
          onChanged: items.isEmpty ? null : onChanged,
        ),
      ],
    );
  }
}
