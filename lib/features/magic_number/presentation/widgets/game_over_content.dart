import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameOverContent extends StatelessWidget {
  final bool hasWon;
  final int secretNumber;
  final VoidCallback onReset;

  const GameOverContent({
    super.key,
    required this.hasWon,
    required this.secretNumber,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final emoji = hasWon ? '🎉' : '💀';
    final title = hasWon ? '¡Ganaste!' : '¡Sin vidas!';
    final subtitle = hasWon
        ? 'Adivinaste el número correctamente.\n¡Eres un genio!'
        : 'El número secreto era:';
    final accentColor = hasWon ? const Color(0xFF4ADE80) : cs.error;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _GlowingEmoji(emoji: emoji, color: accentColor),
        const SizedBox(height: 20),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: accentColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 15,
            color: cs.onSurface.withValues(alpha: 0.6),
            height: 1.6,
          ),
        ),
        if (!hasWon) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            decoration: BoxDecoration(
              color: cs.error.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cs.error.withValues(alpha: 0.4)),
            ),
            child: Text(
              '$secretNumber',
              style: GoogleFonts.poppins(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                color: cs.error,
              ),
            ),
          ),
        ],
        const SizedBox(height: 36),
        // --- Restart Button ---
        ElevatedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Jugar de nuevo'),
          style: ElevatedButton.styleFrom(
            backgroundColor: accentColor,
            foregroundColor: hasWon ? Colors.black87 : Colors.white,
            shadowColor: accentColor.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}

class _GlowingEmoji extends StatefulWidget {
  final String emoji;
  final Color color;

  const _GlowingEmoji({required this.emoji, required this.color});

  @override
  State<_GlowingEmoji> createState() => _GlowingEmojiState();
}

class _GlowingEmojiState extends State<_GlowingEmoji>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _scaleAnim = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.4),
              blurRadius: 32,
              spreadRadius: 8,
            ),
          ],
          color: widget.color.withValues(alpha: 0.1),
          border: Border.all(color: widget.color.withValues(alpha: 0.3), width: 2),
        ),
        child: Center(
          child: Text(widget.emoji, style: const TextStyle(fontSize: 46)),
        ),
      ),
    );
  }
}
