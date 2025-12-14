import 'package:flutter/material.dart';

void main() {
  runApp(const LudoApp());
}

class LudoApp extends StatelessWidget {
  const LudoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ludo Game UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LudoHomePage(),
    );
  }
}

class LudoHomePage extends StatelessWidget {
  const LudoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Screen size ke hisaab se board ka size determine karna behtar hai.
    // Yah ek simple square board layout banayega.
    final double screenWidth = MediaQuery.of(context).size.width;
    final double boardSize = screenWidth * 0.9; // Screen ka 90% size

    return Scaffold(
      appBar: AppBar(
        title: const Text('LUDO'),
        backgroundColor: Colors.blue.shade700,
        // Aapke image mein upar ek blue/white bar hai, jise yahan emulate kiya ja raha hai.
        toolbarHeight: 50,
      ),
      body: Center(
        child: Column(
          children: [
            // Top area (status bar jaisa)
            Container(
              height: 50,
              color: Colors.white,
              alignment: Alignment.center,
              child: const Text('0.06KB/s  |  9:08', style: TextStyle(color: Colors.black54)),
            ),
            
            // Ludo Board Section
            Container(
              margin: const EdgeInsets.all(10),
              width: boardSize,
              height: boardSize,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400, width: 2),
              ),
              child: LudoBoard(boardSize: boardSize),
            ),

            // Dice Area
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: DiceWidget(),
            ),
            
            // Bottom area (agar kuch aur add karna ho)
          ],
        ),
      ),
    );
  }
}

// --- Custom Widgets ---

class LudoBoard extends StatelessWidget {
  final double boardSize;
  const LudoBoard({super.key, required this.boardSize});

  @override
  Widget build(BuildContext context) {
    // Board 3x3 ke main blocks mein divided hai: 
    // Top-Left (Home), Top-Mid (Tracks), Top-Right (Home)
    // Mid-Left (Tracks), Center (Finished Area), Mid-Right (Tracks)
    // Bottom-Left (Home), Bottom-Mid (Tracks), Bottom-Right (Home)
    return Column(
      children: [
        // Top Row: Home (Green) - Track - Home (Yellow)
        Expanded(child: Row(children: [
          Expanded(child: HomeBase(color: Colors.green.shade500)),
          Expanded(child: TrackSegment(color: Colors.grey.shade200, isVertical: false)), // Top Horizontal Track
          Expanded(child: HomeBase(color: Colors.yellow.shade500)),
        ])),

        // Middle Row: Track - Center - Track
        Expanded(child: Row(children: [
          Expanded(child: TrackSegment(color: Colors.grey.shade200, isVertical: true)), // Left Vertical Track
          Expanded(child: CenterPiece(boardSize: boardSize / 3)), // Center Area
          Expanded(child: TrackSegment(color: Colors.grey.shade200, isVertical: true)), // Right Vertical Track
        ])),

        // Bottom Row: Home (Red) - Track - Home (Blue)
        Expanded(child: Row(children: [
          Expanded(child: HomeBase(color: Colors.red.shade500)),
          Expanded(child: TrackSegment(color: Colors.grey.shade200, isVertical: false)), // Bottom Horizontal Track
          Expanded(child: HomeBase(color: Colors.blue.shade500)),
        ])),
      ],
    );
  }
}

// Home Base Widget (e.g., Green, Yellow, Red, Blue)
class HomeBase extends StatelessWidget {
  final Color color;
  const HomeBase({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: Center(
        // Home Square jahan 4 tokens rakhe hain.
        child: Container(
          width: 0.6 * (MediaQuery.of(context).size.width * 0.9 / 3), // HomeBase ke size ka 60%
          height: 0.6 * (MediaQuery.of(context).size.width * 0.9 / 3),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12, width: 2),
          ),
          child: const Padding(
            padding: EdgeInsets.all(4.0),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                // Token dots ko represent karte hain
                CircleAvatar(backgroundColor: Colors.white),
                CircleAvatar(backgroundColor: Colors.white),
                CircleAvatar(backgroundColor: Colors.white),
                CircleAvatar(backgroundColor: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Track Segment Widget (6 tiles)
class TrackSegment extends StatelessWidget {
  final Color color;
  final bool isVertical;
  const TrackSegment({super.key, required this.color, required this.isVertical});

  // Track mein 2 outer columns/rows, aur beech mein ek "safe path" hota hai.
  @override
  Widget build(BuildContext context) {
    // 6x3 ka grid hota hai har segment mein
    // Ya phir 3 main rows/columns, jismein 6-6 tiles hote hain.
    
    // For simplicity, isko sirf outer boundary aur inner safe path dikhaate hain.
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: GridView.builder(
        // Ek segment mein 6 tiles ki lambi line aur 3 tiles ki chauri line hoti hai (Total 6x3 = 18 tiles)
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isVertical ? 3 : 6,
          childAspectRatio: isVertical ? 1 : 1, // Square tiles
        ),
        itemCount: isVertical ? 18 : 18, 
        itemBuilder: (context, index) {
          // Bahut complex logic lagega har tile ko color karne ke liye
          // Yah sirf simple GridView dikha raha hai.
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black12, width: 0.5),
            ),
          );
        },
      ),
    );
  }
}


// Center Piece Widget (Finish Area)
class CenterPiece extends StatelessWidget {
  final double boardSize;
  const CenterPiece({super.key, required this.boardSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      // Finish line ke arrows banane ke liye Stack ya CustomPainter use karna padega.
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Basic Center Diamond Shape
          Transform.rotate(
            angle: 45 * 3.14159 / 180, // 45 degrees
            child: Container(
              width: boardSize * 0.7,
              height: boardSize * 0.7,
              decoration: BoxDecoration(
                // Isko 4 triangles mein divide karne ke liye CustomPainter zyada accha hai
                color: Colors.grey.shade100,
                border: Border.all(color: Colors.black26, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Dice Widget
class DiceWidget extends StatelessWidget {
  const DiceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      // Dice par ek dot dikhane ke liye (representing the number '1')
      child: const Center(
        child: CircleAvatar(
          radius: 4,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}