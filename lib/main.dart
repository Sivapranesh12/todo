import 'package:material_ui/material_ui.dart';
void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    ),
  );
}
class MainPage extends StatelessWidget {
  const MainPage({super.key});
  void _startGame(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GamePage()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.blueAccent,
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  height: 150,
                  minWidth: 150,
                  onPressed: () => _startGame(context),
                  child: const Text(
                    'Start',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.redAccent,
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  height: 150,
                  minWidth: 150,
                  onPressed: () => _startGame(context),
                  child: const Text(
                    'Start',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  static const int _winMargin = 10;

  int _balance = 0; // Positive favors Player A, negative favors Player B
  int _playerAScore = 0;
  int _playerBScore = 0;
  bool _gameOver = false;

  void _onPlayerATap() {
    if (_gameOver) return;
    setState(() {
      _playerAScore++;
      _balance++;
    });
    if (_balance >= _winMargin) {
      _finishGame('Player A', _playerAScore, Colors.blueAccent);
    }
  }

  void _onPlayerBTap() {
    if (_gameOver) return;
    setState(() {
      _playerBScore++;
      _balance--;
    });
    if (_balance <= -_winMargin) {
      _finishGame('Player B', _playerBScore, Colors.redAccent);
    }
  }

  void _finishGame(String winner, int score, Color color) {
    _gameOver = true;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          winner: winner,
          score: score,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double totalHeight = constraints.maxHeight;
          final double blueFraction =
              ((_winMargin + _balance) / (_winMargin * 2)).clamp(0.0, 1.0);
          final double blueHeight = totalHeight * blueFraction;
          final double redHeight = totalHeight - blueHeight;

          return Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 80),
                width: double.infinity,
                height: blueHeight,
                child: Material(
                  color: Colors.blueAccent,
                  child: InkWell(
                    onTap: _onPlayerATap,
                    child: ClipRect(
                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Player A',
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$_playerAScore',
                                  style: const TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 80),
                width: double.infinity,
                height: redHeight,
                child: Material(
                  color: Colors.redAccent,
                  child: InkWell(
                    onTap: _onPlayerBTap,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: ClipRect(
                        child: SingleChildScrollView(
                          physics: const NeverScrollableScrollPhysics(),
                          child: SafeArea(
                            top: false,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  const Expanded(
                                    child: Text(
                                      'Player B',
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '$_playerBScore',
                                    style: const TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.winner,
    required this.score,
    required this.color,
  });

  final String winner;
  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$winner Won!',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Score: $score',
              style: const TextStyle(
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            MaterialButton(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: const StadiumBorder(),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const GamePage()),
                );
              },
              child: const Text(
                'Play Again',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            MaterialButton(
              textColor: Colors.white,
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Back to Home',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
