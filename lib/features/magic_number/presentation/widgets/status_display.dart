import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../viewmodels/magic_number_viewmodel.dart';

class StatusDisplay extends StatelessWidget {
  final int lives;
  final String message;
  final GuessResult lastResult;

  const StatusDisplay({
    super.key,
    required this.lives,
    required this.message,
    required this.lastResult,
  });

  Color _resolveMessageColor(BuildContext context, GuessResult result) {
    final cs = Theme.of(context).colorScheme;
    return switch (result) {
      GuessResult.correct => const Color(0xFF4ADE80),
      GuessResult.veryLow || GuessResult.veryHigh => cs.error,
      GuessResult.slightlyLow || GuessResult.slightlyHigh => const Color(0xFFFBBF24),
      GuessResult.burning => const Color(0xFFF97316),
      GuessResult.none => cs.onSurface.withValues(alpha: 0.7),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _LivesRow(lives: lives),
        const SizedBox(height: 24),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.3),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          ),
          child: Text(
            message,
            key: ValueKey(message),
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: _resolveMessageColor(context, lastResult),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

// --- Private sub-widget: Lives ---
class _LivesRow extends StatelessWidget {
  final int lives;

  const _LivesRow({required this.lives});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        final isAlive = index < lives;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: child,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Icon(
              isAlive ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              key: ValueKey('heart_${index}_$isAlive'),
              color: isAlive
                  ? const Color(0xFFFF4D6D)
                  : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.25),
              size: 30,
            ),
          ),
        );
      }),
    );
  }
}
