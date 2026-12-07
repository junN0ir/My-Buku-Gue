import 'package:flutter/material.dart';

class BookSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onTap;
  final String hintText;

  const BookSearchBar({
    super.key,
    this.controller,
    this.autofocus = false,
    this.onChanged,
    this.onClear,
    this.onTap,
    this.hintText = 'Cari Judul, Penulis, Genre',
  });

  @override
  Widget build(BuildContext context) {
    final isInteractiveInput = controller != null;

    final content = Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: isInteractiveInput
                ? TextField(
                    controller: controller,
                    autofocus: autofocus,
                    onChanged: onChanged,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle:
                          const TextStyle(color: Colors.grey, fontSize: 14),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  )
                : Text(
                    hintText,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
          ),
          if (isInteractiveInput && controller!.text.isNotEmpty)
            GestureDetector(
              onTap: onClear ?? () => controller!.clear(),
              child: const Icon(Icons.close, color: Colors.grey, size: 20),
            ),
        ],
      ),
    );

    if (!isInteractiveInput && onTap != null) {
      return GestureDetector(onTap: onTap, child: content);
    }

    return content;
  }
}
