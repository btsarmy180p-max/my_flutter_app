
import 'package:flutter/material.dart';

void main() {
  runApp(const EmotionGameApp());
}

class EmotionGameApp extends StatelessWidget {
  const EmotionGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'بازی مهارت‌های هیجانی',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8C79C6),
        ),
      ),
      home: const SituationScreen(),
    );
  }
}

class SituationScreen extends StatefulWidget {
  const SituationScreen({super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  int? selectedAnswer;

  void chooseAnswer(int answer) {
    setState(() {
      selectedAnswer = answer;
    });
  }

  void restartGame() {
    setState(() {
      selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool answered = selectedAnswer != null;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8EE),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    '🌈 باشگاه قهرمانان احساس',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF59447D),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'تو چه تصمیمی می‌گیری؟',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 22),

                  // تصویر ساده و کودکانه موقعیت
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE7FA),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '🧒🏻  🫸  🧒🏻',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 66),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'یک اتفاق در حیاط مدرسه!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF59447D),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Text(
                            'داری بازی می‌کنی که یک کودک تو را هل می‌دهد. '
                            'حالا نوبت توست که تصمیم بگیری چه کار کنی.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              height: 1.8,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'کدام کار بهتر است؟',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // گزینه اول
                  _buildOption(
                    number: 1,
                    text: 'من هم او را هل می‌دهم.',
                    color: const Color(0xFFFFE2DE),
                    onTap: () => chooseAnswer(1),
                    selected: selectedAnswer == 1,
                  ),

                  const SizedBox(height: 12),

                  // گزینه دوم
                  _buildOption(
                    number: 2,
                    text: 'از او فاصله می‌گیرم و به مادرم یا یک بزرگسال مورد اعتماد می‌گویم.',
                    color: const Color(0xFFDDF4E5),
                    onTap: () => chooseAnswer(2),
                    selected: selectedAnswer == 2,
                  ),

                  if (answered) ...[
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: selectedAnswer == 2
                            ? const Color(0xFFDDF4E5)
                            : const Color(0xFFFFEED0),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        children: [
                          Text(
                            selectedAnswer == 2
                                ? '⭐ آفرین! تصمیم امنی است.'
                                : '💛 بیا یک راه امن‌تر پیدا کنیم.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            selectedAnswer == 2
                                ? 'لازم نیست برای دفاع از خودت کسی را هل بدهی. '
                                  'می‌توانی فاصله بگیری، محکم بگویی «این کار را نکن» '
                                  'و از یک بزرگسال کمک بخواهی.'
                                : 'می‌فهمم که ممکن است عصبانی شوی. '
                                  'اما هل دادن متقابل می‌تواند اوضاع را بدتر کند. '
                                  'فاصله بگیر و از یک بزرگسال کمک بخواه. '
                                  'اگر خطری وجود دارد، اول به جای امن برو.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.9,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: restartGame,
                        icon: const Icon(Icons.refresh),
                        label: const Text('دوباره بازی کنیم'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8C79C6),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  const Text(
                    'هر احساسی داری، می‌توانی آن را بشناسی و برای انتخاب راه امن تمرین کنی. 💜',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      height: 1.8,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOption({
    required int number,
    required String text,
    required Color color,
    required VoidCallback onTap,
    required bool selected,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: selected ? color : Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected
                    ? const Color(0xFF8C79C6)
                    : const Color(0xFFE5DFED),
                width: selected ? 2.5 : 1,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: color,
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.8,
                      color: Colors.black87,
                    ),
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
