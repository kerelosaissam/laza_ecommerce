import 'package:flutter/material.dart';
import 'package:laza_ecommerce/core/mainColors.dart';

class Buttonwidget extends StatefulWidget {
  const Buttonwidget({
    super.key,
    required this.title,
    required this.maleOrfemale,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool maleOrfemale; // true = Male, false = Female
  final bool isSelected; // هل الزرار متعلم عليه ولا لا
  final VoidCallback onTap;

  @override
  State<Buttonwidget> createState() => _ButtonwidgetState();
}

class _ButtonwidgetState extends State<Buttonwidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 140,
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? (widget.maleOrfemale
                    ? Appcolors
                          .backgroundColor1 // Men selected
                    : Appcolors.backgroundColor1) // Women selected
              : Colors.grey.shade50, // Not selected
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            widget.title,
            style: TextStyle(
              color: widget.isSelected
                  ? (widget.maleOrfemale
                        ? const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ) // Men text selected
                        : Colors.white) // Women text selected
                  : Colors.black45, // Not selected
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
