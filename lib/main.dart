
import 'package:flutter/material.dart';
import 'mia_intro_screen.dart';

void main() {
  runApp(const EmotionGameApp());
}

const purple = Color(0xFF48128C);
const yellow = Color(0xFFFFD83D);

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
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
      ),
      home: const LoginScreen(),
    );
  }
}

// ---------------- صفحه ورود بازی ----------------

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final nameController = TextEditingController();
  int? selectedAge;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void startAdventure() {
    if (nameController.text.trim().isEmpty ||
        selectedAge == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'قهرمان! اسمت رو بنویس و سنت رو انتخاب کن ⭐',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MiaIntroScreen(
          childName: nameController.text.trim(),
          onContinue: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SituationScreen(),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'welcome_bg.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0x001E073D),
                    Color(0x8835106E),
                    Color(0xCC35106E),
                  ],
                  stops: [0.35, 0.48, 0.72, 1.0],
                ),
              ),
            ),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          22, 0, 22, 18,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              height: constraints.maxHeight * 0.37,
                            ),

                            const Text(
                              'سلام قهرمان! ⭐',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: yellow,
                                shadows: [
                                  Shadow(
                                    color: Colors.black54,
                                    blurRadius: 10,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 7),

                            const Text(
                              'آماده‌ای دنیای احساسات رو کشف کنیم؟',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black45,
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 22),

                            const Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '👑 اسم قهرمان چیه؟',
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 9),

                            TextField(
                              controller: nameController,
                              textAlign: TextAlign.center,
                              maxLength: 25,
                              style: const TextStyle(
                                color: purple,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                hintText: 'اسمت رو بنویس...',
                                hintStyle: TextStyle(
                                  color: purple.withOpacity(0.7),
                                ),
                                filled: true,
                                fillColor: const Color(0xFFFFF5DB)
                                    .withOpacity(0.94),
                                contentPadding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 13,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(22),
                                  borderSide: const BorderSide(
                                    color: yellow,
                                    width: 2,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(22),
                                  borderSide: const BorderSide(
                                    color: yellow,
                                    width: 2,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(22),
                                  borderSide: const BorderSide(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 13),

                            const Text(
                              '🎂 چند سالته؟',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 10,
                              runSpacing: 10,
                              children: List.generate(6, (index) {
                                final age = index + 7;
                                final isSelected = selectedAge == age;

                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedAge = age;
                                    });
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(
                                      milliseconds: 180,
                                    ),
                                    width: 43,
                                    height: 45,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? yellow
                                          : const Color(0xFF7135B5)
                                              .withOpacity(0.92),
                                      borderRadius:
                                          BorderRadius.circular(15),
                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.white
                                            : const Color(0xFFD8B8FF),
                                        width: isSelected ? 3 : 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withOpacity(0.2),
                                          blurRadius: 5,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      '$age',
                                      style: TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w900,
                                        color: isSelected
                                            ? purple
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),

                            const SizedBox(height: 23),

                            SizedBox(
                              width: double.infinity,
                              height: 62,
                              child: ElevatedButton.icon(
                                onPressed: startAdventure,
                                icon: const Icon(
                                  Icons.rocket_launch_rounded,
                                  size: 27,
                                ),
                                label: const Text(
                                  'بزن بریم!',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yellow,
                                  foregroundColor: purple,
                                  elevation: 10,
                                  shadowColor: Colors.black54,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(23),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            const Text(
                              '✨ ماجراجویی تو تازه شروع شده! ✨',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- صفحه بازی ----------------

class SituationScreen extends StatefulWidget {
  const SituationScreen({super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  int? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8EE),
        appBar: AppBar(
          backgroundColor: purple,
          foregroundColor: Colors.white,
          title: const Text('باشگاه قهرمانان احساس'),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'تو چه تصمیمی می‌گیری؟',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: purple,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE7FA),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        '🧒🏻  🫸  🧒🏻',
                        style: TextStyle(fontSize: 62),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'یک اتفاق در حیاط مدرسه!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: purple,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'داری بازی می‌کنی که یک کودک تو را هل می‌دهد. '
                        'حالا نوبت توست که تصمیم بگیری چه کار کنی.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.8,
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

                const SizedBox(height: 12),

                _option(
                  1,
                  'من هم او را هل می‌دهم.',
                  const Color(0xFFFFE2DE),
                ),

                const SizedBox(height: 12),

                _option(
                  2,
                  'از او فاصله می‌گیرم و به یک بزرگسال مورد اعتماد می‌گویم.',
                  const Color(0xFFDDF4E5),
                ),

                if (selectedAnswer != null) ...[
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
                    child: Text(
                      selectedAnswer == 2
                          ? '⭐ آفرین! فاصله گرفتن و کمک خواستن، انتخاب امنی است.'
                          : '💛 عصبانی شدن قابل درک است؛ اما هل دادن می‌تواند اوضاع را بدتر کند. فاصله بگیر و از یک بزرگسال کمک بخواه.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        selectedAnswer = null;
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('دوباره بازی کنیم'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _option(int number, String text, Color color) {
    final selected = selectedAnswer == number;

    return SizedBox(
      width: double.infinity,
      child: Material(
        color: selected ? color : Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            setState(() {
              selectedAnswer = number;
            });
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? purple : const Color(0xFFE5DFED),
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
