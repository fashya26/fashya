import 'package:flutter/material.dart';
import 'dart:math';

class SpinWheel extends StatefulWidget {
  @override
  _SpinWheelState createState() => _SpinWheelState();
}

class _SpinWheelState extends State<SpinWheel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentAngle = 0;
  bool _isSpinning = false;

  List<String> rewards = [
    "10% DISKON",
    "GRATIS ONGKIR",
    "Coba Lagi",
    "5% DISKON",
    "100 Poin",
    "VOUCHER \$5",
    "15% DISKON",
    "HADIAH SPESIAL"
  ];

  List<Color> colors = [
    const Color.fromARGB(255, 246, 198, 234),
    const Color.fromARGB(255, 166, 200, 227),
    const Color.fromARGB(255, 239, 184, 184),
    const Color.fromARGB(255, 236, 216, 187),
    const Color.fromARGB(255, 193, 237, 195),
    const Color.fromARGB(255, 224, 174, 233),
    const Color.fromARGB(255, 234, 162, 186),
    const Color.fromARGB(255, 194, 242, 237),
  ];

  String _result = "Spin!";
  String _prize = "GET YOUR REWARD ^^";

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    _animation = Tween<double>(begin: 0, end: 0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startSpin() {
    if (_isSpinning) return;

    setState(() {
      _isSpinning = true;
      _result = "Wait...";
      _prize = "";
    });

    Random random = Random();
    double totalAngle =
        (2 * pi * (5 + random.nextInt(3))) + random.nextDouble() * 2 * pi;

    _animation = Tween<double>(
      begin: _currentAngle,
      end: _currentAngle + totalAngle,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.decelerate,
    ))
      ..addListener(() {
        setState(() {
          _currentAngle = _animation.value;
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _showResult();
        }
      });

    _controller.reset();
    _controller.forward();
  }

  void _showResult() {
    double angle = _currentAngle % (2 * pi);
    double segmentAngle = (2 * pi) / rewards.length;

    double pointerAngle = -pi / 2;

    double relativeAngle = angle - pointerAngle;

    if (relativeAngle < 0) relativeAngle += 2 * pi;
    if (relativeAngle >= 2 * pi) relativeAngle -= 2 * pi;

    // Hitung index
    int index = (relativeAngle ~/ segmentAngle);

    index = index % rewards.length;

    setState(() {
      _isSpinning = false;
      _result = "CONGRATS!";
      _prize = rewards[index];
    });

    print(
        "Sudut: ${angle.toStringAsFixed(2)}, Relative: ${relativeAngle.toStringAsFixed(2)}, Index: $index, Hadiah: ${rewards[index]}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Spin Wheel Sya's",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            fontFamily: 'Times New Roman',
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 167, 215, 251),
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 30),
                  child: Column(
                    children: [
                      Icon(Icons.casino,
                          size: 60,
                          color: const Color.fromARGB(255, 150, 199, 239)),
                      SizedBox(height: 10),
                      Text(
                        "SPIN & WIN",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 210, 153, 228),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Enjoy Your Spin!",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                // WHEEL
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: _currentAngle,
                      child: Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white,
                              const Color.fromARGB(255, 163, 206, 223)
                            ],
                          ),
                          border: Border.all(
                              width: 5,
                              color: const Color.fromARGB(255, 240, 158, 220)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              blurRadius: 15,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: CustomPaint(
                          painter: _WheelPainter(
                            segments: rewards.length,
                            colors: colors,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      child: Icon(
                        Icons.arrow_drop_down,
                        size: 40,
                        color: const Color.fromARGB(255, 252, 250, 250),
                      ),
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(
                            width: 4,
                            color: const Color.fromARGB(255, 230, 161, 227)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.casino,
                        color: const Color.fromARGB(255, 149, 217, 246),
                        size: 30,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40),

                // TOMBOL SPIN
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSpinning ? null : _startSpin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 222, 173, 215),
                      padding: EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: _isSpinning
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                "SEDANG BERPUTAR...",
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          )
                        : Text(
                            "Let's Spin",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                SizedBox(height: 30),

                // HASIL
                Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        _result,
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        _prize,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 85, 71, 51),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                Text(
                  "🎁 DAFTAR HADIAH",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
                SizedBox(height: 15),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(rewards.length, (index) {
                    return Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      decoration: BoxDecoration(
                        color: colors[index].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        rewards[index],
                        style: TextStyle(
                          color: colors[index],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),

                SizedBox(height: 20),

                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Spin wheel bisa diputar sepuasnya setiap hari",
                          style: TextStyle(color: Colors.blue.shade800),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  final int segments;
  final List<Color> colors;

  _WheelPainter({required this.segments, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final sweepAngle = 2 * pi / segments;

    for (int i = 0; i < segments; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * sweepAngle,
        sweepAngle,
        true,
        paint,
      );
    }

    for (int i = 0; i < segments; i++) {
      final linePaint = Paint()
        ..color = Colors.white
        ..strokeWidth = 2;

      canvas.drawLine(
        center,
        Offset(
          center.dx + radius * cos(i * sweepAngle),
          center.dy + radius * sin(i * sweepAngle),
        ),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
