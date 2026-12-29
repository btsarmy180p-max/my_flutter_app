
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
      home: const LoginScreen(),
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}



                  const SizedBox(height: 18),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E8),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: const Column(
                      children: [
                        Text(
                          'سلام، خوش اومدی! 🤩',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF48128C),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'اینجا قراره کلی چیز تازه کشف کنیم '
                          'و با هم ماجراجویی کنیم!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17,
                            height: 1.8,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'آماده‌ای قهرمان؟ 🚀',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8129E8),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '🧑 اسمت چیه؟',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF48128C),
                          ),
                        ),
                        const SizedBox(height: 10),

                        TextField(
                          controller: nameController,
                          maxLength: 25,
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: 'اسمت رو اینجا بنویس',
                            filled: true,
                            fillColor: const Color(0xFFF4EAFE),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          '🎂 چند سالته؟',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF48128C),
                          ),
                        ),
                        const SizedBox(height: 10),

                        DropdownButtonFormField<int>(
                          value: selectedAge,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF4EAFE),
                            hintText: 'سنت رو انتخاب کن',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          items: List.generate(
                            6,
                            (index) => DropdownMenuItem(
                              value: index + 7,
                              child: Text('${index + 7} سال'),
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              selectedAge = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: startAdventure,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD83D),
                        foregroundColor: const Color(0xFF48128C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'بزن بریم! 🚀',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),
                  const Text(
                    '✨ ماجراجویی تو تازه شروع شده! ✨',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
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
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController nameController =
      TextEditingController();

  int? selectedAge;

  final Color purple = const Color(0xFF541B91);
  final Color yellow = const Color(0xFFFFD43B);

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
          content: Text('قهرمان! اول اسمت و سنت رو انتخاب کن 😊'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SituationScreen(),
      ),
    );
  }

  Widget gameLabel(String text, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: yellow, size: 23),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF35106E),
                Color(0xFF6926B2),
                Color(0xFF391064),
              ],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 30,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // تصویر قهرمان‌ها
                        ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: SizedBox(
                            width: double.infinity,
                            height: 245,
                            child: Image.asset(
                              'file_0000000056ac91f59e950504d26e4a33.png',
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // عنوان بازی
                        Text(
                          'سلام قهرمان! ⭐',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: yellow,
                            shadows: const [
                              Shadow(
                                color: Colors.black38,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'آماده‌ای دنیای احساسات رو کشف کنیم؟',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.7,
                          ),
                        ),

                        const SizedBox(height: 22),

                        // نام کودک
                        gameLabel('اسم قهرمان چیه؟', Icons.person),

                        const SizedBox(height: 10),

                        TextField(
                          controller: nameController,
                          textAlign: TextAlign.center,
                          maxLength: 25,
                          style: TextStyle(
                            color: purple,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: 'اسم قشنگت رو بنویس...',
                            hintStyle: TextStyle(
                              color: purple.withOpacity(0.65),
                              fontSize: 15,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFFFF1D2),
                            contentPadding:
                                const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 17,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: yellow,
                                width: 3,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: const BorderSide(
                                color: Colors.white,
                                width: 3,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // انتخاب سن با دکمه‌های بازی
                        gameLabel('چند سالته؟', Icons.cake),

                        const SizedBox(height: 14),

                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 9,
                          runSpacing: 12,
                          children: List.generate(6, (index) {
                            final age = index + 7;
                            final selected = selectedAge == age;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedAge = age;
                                });
                              },
                              child: AnimatedContainer(
                                duration:
                                    const Duration(milliseconds: 180),
                                width: 48,
                                height: 52,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? yellow
                                      : const Color(0xFF8549CC),
                                  borderRadius:
                                      BorderRadius.circular(17),
                                  border: Border.all(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFFB88BFF),
                                    width: selected ? 3 : 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: selected ? 10 : 4,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  '$age',
                                  style: TextStyle(
                                    color: selected
                                        ? purple
                                        : Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 28),

                        // دکمه شروع ماجراجویی
                        SizedBox(
                          width: double.infinity,
                          height: 68,
                          child: ElevatedButton.icon(
                            onPressed: startAdventure,
                            icon: const Icon(
                              Icons.rocket_launch_rounded,
                              size: 28,
                            ),
                            label: const Text(
                              'بزن بریم!',
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: yellow,
                              foregroundColor: purple,
                              elevation: 8,
                              shadowColor: Colors.black45,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(28),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        const Text(
                          '✨ ماجراجویی تو تازه شروع شده! ✨',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
