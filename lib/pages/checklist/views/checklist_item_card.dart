import 'dart:io';
import 'package:flutter/material.dart';

class ChecklistItemCard extends StatelessWidget {
  final String title;
  final String? localImagePath;
  final bool value;
  final Function(bool) onChanged;

  const ChecklistItemCard({
    super.key,
    required this.title,
    this.localImagePath,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: value ? const Color(0xFFE8F5E9) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: value ? Colors.green.shade400 : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: value ? Colors.green.withOpacity(0.15) : Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image Circle (Left Side)
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: value ? Colors.white.withOpacity(0.5) : Colors.grey.shade50,
                shape: BoxShape.circle,
                image: localImagePath != null
                    ? DecorationImage(
                  image: FileImage(File(localImagePath!)),
                  fit: BoxFit.cover,
                  opacity: value ? 0.4 : 1.0,
                )
                    : null,
              ),
              child: localImagePath == null
                  ? Icon(Icons.image, color: Colors.grey.shade300, size: 24)
                  : value
                  ? const Center(
                  child: Icon(Icons.check_circle, color: Colors.green, size: 28))
                  : null,
            ),

            const SizedBox(width: 12),

            // Text (Centered in remaining space)
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center, // CHANGED: Centers text horizontally
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: value ? FontWeight.bold : FontWeight.w600,
                  color: value ? Colors.green.shade800 : Colors.blueGrey.shade700,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}