import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salapify/core/theme/app_colors.dart';

class AnimatedAppName extends StatelessWidget {
  const AnimatedAppName({super.key});

  static const String _name = 'Salapify';
  static const int _splitAt = 6; 

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExt>()!;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    // Inherit size from AuthHeader's DefaultTextStyle, swap the font.
    final base = GoogleFonts.outfit(
      textStyle: DefaultTextStyle.of(context).style,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    );

    final letters = <Widget>[];
    for (var i = 0; i < _name.length; i++) {
      final isAccent = i >= _splitAt;

      Widget letter = Text(
        _name[i],
        style: base.copyWith(
          color: isAccent ? colors.primary : colors.textPrimary,
        ),
      );

      if (!reduceMotion) {
        var animated = letter
            .animate(delay: (i * 60).ms)
            .fadeIn(duration: 350.ms, curve: Curves.easeOut)
            .slideY(
              begin: 0.4,
              end: 0,
              duration: 350.ms,
              curve: Curves.easeOut,
            );

        if (isAccent) {
          animated = animated.scaleXY(
            begin: 0.6,
            end: 1,
            duration: 500.ms,
            curve: Curves.elasticOut,
          );
        }

        letter = animated;
      }
      letters.add(letter);
    }

    Widget word = Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: letters,
    );

    if (!reduceMotion) {
      word = word
          .animate(onPlay: (c) => c.repeat())
          .shimmer(
            delay: 3.seconds,
            duration: 1400.ms,
            color: Colors.white.withValues(alpha: 0.65),
          );
    }

    return Semantics(
      label: _name,
      excludeSemantics: true,
      child: Align(
        alignment: Alignment.centerLeft,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: word,
        ),
      ),
    );
  }
}