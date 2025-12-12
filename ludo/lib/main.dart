import 'package:flutter/material.dart';

void main() => runApp(const LudoBoardApp());

class LudoBoardApp extends StatelessWidget {
  const LudoBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: LudoBoard()),
      ),
    );
  }
}

// ===================== LUDO BOARD WIDGET =====================
class LudoBoard extends StatelessWidget {
  const LudoBoard({super.key});

  @override
  Widget build(BuildContext context) {
    // 15×15 grid = total 225 boxes
    const rows = 15;
    const cols = 15;

    // UPDATED color map with 2x2 white centers in each quadrant
    Color getColor(int r, int c) {
      // Top-left (Green) quadrant rows 0..5, cols 0..5
      if (r < 6 && c < 6) {
        // carve out 2x2 white center inside this quadrant at (2..3, 2..3)
        if (r >= 2 && r <= 3 && c >= 2 && c <= 3) return Colors.white;
        return Colors.green.shade400;
      }

      // Top-right (Yellow) quadrant rows 0..5, cols 9..14
      if (r < 6 && c > 8) {
        // center of this quadrant at rows 2..3, cols 11..12
        if (r >= 2 && r <= 3 && c >= 11 && c <= 12) return Colors.white;
        return Colors.yellow.shade400;
      }

      // Bottom-left (Red) quadrant rows 9..14, cols 0..5
      if (r > 8 && c < 6) {
        // center at rows 11..12, cols 2..3
        if (r >= 11 && r <= 12 && c >= 2 && c <= 3) return Colors.white;
        return Colors.red.shade400;
      }

      // Bottom-right (Blue) quadrant rows 9..14, cols 9..14
      if (r > 8 && c > 8) {
        // center at rows 11..12, cols 11..12
        if (r >= 11 && r <= 12 && c >= 11 && c <= 12) return Colors.white;
        return Colors.blue.shade400;
      }

      // Middle cross colors (path to center)
      if (c == 7 && r < 7) return Colors.yellow;
      if (r == 7 && c < 7) return Colors.green;
      if (c == 7 && r > 7) return Colors.blue;
      if (r == 7 && c > 7) return Colors.red;

      // Safe black spots (example positions)
      if ((r == 1 && c == 6) ||
          (r == 6 && c == 1) ||
          (r == 6 && c == 13) ||
          (r == 8 && c == 1) ||
          (r == 8 && c == 13) ||
          (r == 13 && c == 8)) {
        return Colors.black;
      }

      // Center star
      if (r == 7 && c == 7) return Colors.orange;

      return Colors.white;
    }

    return SizedBox(
      width: 330,
      height: 330,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: cols),
        itemCount: rows * cols,
        itemBuilder: (_, index) {
          final r = index ~/ cols;
          final c = index % cols;
          return Container(
            decoration: BoxDecoration(
              color: getColor(r, c),
              border: Border.all(color: Colors.black, width: .7),
            ),
          );
        },
      ),
    );
  }
}