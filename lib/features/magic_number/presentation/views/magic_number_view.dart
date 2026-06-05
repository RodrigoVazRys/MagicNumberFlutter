import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../viewmodels/magic_number_viewmodel.dart';
import '../widgets/game_controls.dart';
import '../widgets/game_over_content.dart';
import '../widgets/status_display.dart';

class MagicNumberView extends StatelessWidget {
  const MagicNumberView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F1A),
              Color(0xFF1A1030),
              Color(0xFF0F0F1A),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- Header ---
                  _Header(),
                  const SizedBox(height: 36),
                  // --- Game Card ---
                  _GameCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- Header ---
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF7C3AED), Color(0xFF06B6D4)],
          ).createShader(bounds),
          child: Text(
            '✨ Magic Number',
            style: GoogleFonts.poppins(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Encuentra el número secreto entre 1 y 50',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}

// --- Game Card ---
class _GameCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Consumer<MagicNumberViewModel>(
          builder: (context, vm, _) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.88, end: 1.0).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: child,
                ),
              ),
              child: vm.isGameOver
                  ? GameOverContent(
                      key: const ValueKey('game_over'),
                      hasWon: vm.hasWon,
                      secretNumber: vm.secretNumber,
                      onReset: vm.resetGame,
                    )
                  : _ActiveGameContent(
                      key: const ValueKey('active_game'),
                      vm: vm,
                    ),
            );
          },
        ),
      ),
    );
  }
}

// --- Active Game ---
class _ActiveGameContent extends StatelessWidget {
  final MagicNumberViewModel vm;

  const _ActiveGameContent({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusDisplay(
          lives: vm.lives,
          message: vm.message,
          lastResult: vm.lastResult,
        ),
        const SizedBox(height: 32),
        const Divider(height: 1, thickness: 1),
        const SizedBox(height: 28),
        const GameControls(),
      ],
    );
  }
}
