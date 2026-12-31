import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class MendoraLogo extends StatelessWidget {
  final double size;
  final bool inverted;

  const MendoraLogo({
    super.key,
    this.size = 88,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = inverted ? Colors.white : AppTheme.primaryBlue;
    final iconColor = inverted ? AppTheme.primaryBlue : Colors.white;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: (inverted ? Colors.black : AppTheme.primaryBlue)
                .withOpacity(0.22),
            blurRadius: size * 0.26,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shield_outlined,
            size: size * 0.72,
            color: iconColor.withOpacity(0.2),
          ),
          Icon(
            Icons.build_rounded,
            size: size * 0.48,
            color: iconColor,
          ),
        ],
      ),
    );
  }
}
