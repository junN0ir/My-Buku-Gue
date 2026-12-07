import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final double logoHeight;
  final double titleHeight;
  final double spacing;
  final double fallbackIconSize;
  final double fallbackFontSize;
  final double? fallbackLetterSpacing;

  const AuthHeader({
    super.key,
    this.logoHeight = 80,
    this.titleHeight = 48,
    this.spacing = 12,
    this.fallbackIconSize = 40,
    this.fallbackFontSize = 20,
    this.fallbackLetterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/logomybookgweh-nobg.png',
            height: logoHeight,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.menu_book_rounded,
              color: primary,
              size: fallbackIconSize,
            ),
          ),
          SizedBox(height: spacing),
          Image.asset(
            'assets/LogoTulisan-nobg.png',
            height: titleHeight,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Text(
              'My Buku Gue',
              style: TextStyle(
                fontSize: fallbackFontSize,
                fontWeight: FontWeight.bold,
                color: primary,
                letterSpacing: fallbackLetterSpacing,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
