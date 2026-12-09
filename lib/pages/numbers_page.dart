import 'package:material_ui/material_ui.dart';

class NumbersPage extends StatefulWidget {
  const NumbersPage({super.key});

  @override
  State<NumbersPage> createState() => _NumbersPageState();
}

class _NumbersPageState extends State<NumbersPage> {
  static const int totalRounds = 10;
  static const int roundsToWin = 6;

  late List<int> numbers; // unused numbers from 1 to 100
  late int leftNumber;
  late int rightNumber;

  int round = 1;
  int correct = 0;
  bool isGameOver = false;

//init

  @override
  void initState() {
    super.initState();
    // Shuffle once; every number is used only once, so none repeats.
    numbers = List.generate(100, (index) => index + 1)..shuffle();
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = numbers.removeLast();
    rightNumber = numbers.removeLast();
  }

  void restartGame() {
    setState(() {
      numbers = List.generate(100, (index) => index + 1)..shuffle();
      round = 1;
      correct = 0;
      isGameOver = false;
      generateNumbers();
    });
  }
  //choosenum

  void chooseNumber(int selected, int other) {
    if (isGameOver) return;

    setState(() {
      if (selected > other) {
        correct++;
      }

      if (round == totalRounds) {
        isGameOver = true;
      } else {
        round++;
        generateNumbers();
      }
    });
  }

  Widget numberBox(Key key, int number, int other) {
    return GestureDetector(
      key: key,
      onTap: isGameOver ? null : () => chooseNumber(number, other),
      child: Container(
        width: 120,
        height: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isGameOver ? Color(0xFFF3F1F7) : Color(0xFFEDE8FD),
          border: Border.all(
            color: isGameOver ? Color(0xFFD3CFE0) : Color(0xFF9F8FE6),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$number',
          style: TextStyle(
            fontSize: 44,
            fontWeight: FontWeight.bold,
            color: isGameOver ? Colors.grey : Colors.black,
          ),
        ),
      ),
    );
  }

// column 

  Widget resultSection() {
    final bool won = correct >= roundsToWin;

    return Column(
      children: [
        const Text(
          'Result',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text('Correct: $correct', style: const TextStyle(fontSize: 20)),
        Text(
          'Incorrect: ${totalRounds - correct}',
          style: const TextStyle(fontSize: 20),
        ),
        const SizedBox(height: 16),
        Text(
          won ? 'You Won' : 'You Lose',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: won ? Color(0xFF4FB38F) : Color(0xFFE67E7E),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: restartGame,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFB9A7F0),
            foregroundColor: Colors.white,
          ),
          child: const Text('Restart'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF4EA),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 340,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Color(0xFFB9A7F0), width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Number Generator',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isGameOver ? 'Game Over' : 'Round $round of $totalRounds',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      numberBox(const Key('left'), leftNumber, rightNumber),
                      numberBox(const Key('right'), rightNumber, leftNumber),
                    ],
                  ),
                  const SizedBox(height: 30),
                  if (isGameOver) resultSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}