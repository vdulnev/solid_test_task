import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod/legacy.dart';

/// Data class to hold both background and text colors
class ColorState {
  /// Background color
  final Color background;

  /// Text color
  final Color text;

  /// Public constructor
  ColorState({required this.background, required this.text});
}

/// StateNotifier that manages both colors
class ColorNotifier extends StateNotifier<ColorState> {
  /// Public constructor
  ColorNotifier()
      : super(ColorState(background: Colors.white, text: Colors.black));

  final Random _rnd = Random();

  /// Changes background colour to next random value
  /// and adjust text color for better visibility
  void changeColor() {
    final bg = Color.fromARGB(
      255,
      _rnd.nextInt(256),
      _rnd.nextInt(256),
      _rnd.nextInt(256),
    );

    final text = bg.computeLuminance() > 0.5 ? Colors.black : Colors.white;

    state = ColorState(background: bg, text: text);
  }
}

/// Provider for the color state
final colorProvider = StateNotifierProvider<ColorNotifier, ColorState>(
      (ref) => ColorNotifier(),
);

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

/// Application widget
class MyApp extends StatelessWidget {
  /// Public constructor
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomeWidget());
  }
}

/// Screen widget
class HomeWidget extends HookConsumerWidget {
  /// Public constructor
  const HomeWidget({super.key});

  static const _bgAnimationDuration = Duration(milliseconds: 400);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorState = ref.watch(colorProvider);

    void changeColor() {
      ref.read(colorProvider.notifier).changeColor();
    }

    return Scaffold(
      body: GestureDetector(
        onTap: changeColor,
        child: AnimatedContainer(
          duration: _bgAnimationDuration,
          color: colorState.background,
          child: Center(
            child: Text(
              'Hello there',
              style: TextStyle(fontSize: 30, color: colorState.text),
            ),
          ),
        ),
      ),
    );
  }
}
