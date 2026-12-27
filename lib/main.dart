import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const PioneersApp());

const navy = Color(0xFF101B3D);
const violet = Color(0xFF6657E8);
const gold = Color(0xFFFFC857);

class PioneersApp extends StatefulWidget {
  const PioneersApp({super.key});
  @override
  State<PioneersApp> createState() => _PioneersAppState();
}

class _PioneersAppState extends State<PioneersApp> {
  bool isDark = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => isDark = prefs.getBool('dark_mode') ?? false);
  }

  Future<void> _toggleTheme(bool value) async {
    setState(() => isDark = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', value);
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'مدينة الألعاب الذكية',
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Arial',
          colorScheme: ColorScheme.fromSeed(seedColor: violet, brightness: Brightness.light),
          scaffoldBackgroundColor: const Color(0xFFF5F6FC),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: navy),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Arial',
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(seedColor: violet, brightness: Brightness.dark),
          scaffoldBackgroundColor: const Color(0xFF101522),
          cardColor: const Color(0xFF202A3B),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
        ),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: HomePage(isDark: isDark, onThemeChanged: _toggleTheme),
        ),
      );
}

class GameCategory {
  final String title, subtitle, emoji;
  final Color color;
  final List<Question> questions;
  const GameCategory(this.title, this.subtitle, this.emoji, this.color, this.questions);
}

class Question {
  final String text;
  final List<String> options;
  final int answer;
  final String fact;
  const Question(this.text, this.options, this.answer, this.fact);
}

final games = <GameCategory>[
  GameCategory('تحدي العباقرة', 'ذكاء وثقافة وعلوم', '🧠', const Color(0xFF6859E8), [
    const Question('ما الكوكب المعروف بالكوكب الأحمر؟', ['الزهرة', 'المريخ', 'زحل', 'عطارد'], 1, 'يظهر المريخ بلون مائل إلى الأحمر بسبب أكاسيد الحديد على سطحه.'),
    const Question('كم عدد أضلاع الشكل السداسي؟', ['خمسة', 'ستة', 'سبعة', 'ثمانية'], 1, 'الشكل السداسي له ستة أضلاع وست زوايا.'),
    const Question('ما أكبر محيط على الأرض؟', ['الأطلسي', 'الهندي', 'الهادئ', 'المتجمد'], 2, 'المحيط الهادئ هو أكبر محيطات العالم.'),
    const Question('أي حاسة نستخدمها للتعرف على الروائح؟', ['السمع', 'البصر', 'الشم', 'اللمس'], 2, 'الأنف عضو حاسة الشم.'),
  ]),
  GameCategory('كنز اللغة العربية', 'حروف وكلمات ولغة', '📚', const Color(0xFFE69A32), [
    const Question('ما جمع كلمة «كتاب»؟', ['كتابات', 'كتب', 'كاتبون', 'مكتبة'], 1, 'جمع كتاب هو كُتُب.'),
    const Question('أي الكلمات كُتبت كتابة صحيحة؟', ['مسؤلية', 'مسؤولية', 'مسئوليه', 'مسولية'], 1, 'تكتب كلمة مسؤولية بهذا الشكل.'),
    const Question('ما ضد كلمة «الشجاعة»؟', ['الإقدام', 'الجرأة', 'الجبن', 'القوة'], 2, 'الجبن هو ضد الشجاعة.'),
    const Question('أي كلمة تبدأ بهمزة قطع؟', ['استعمال', 'ابن', 'أحمد', 'اسم'], 2, 'كلمة أحمد تبدأ بهمزة قطع.'),
  ]),
  GameCategory('عالم الاكتشاف', 'جسم الإنسان والفضاء', '🔬', const Color(0xFF249D9A), [
    const Question('ما العضو الذي يضخ الدم في الجسم؟', ['الرئة', 'القلب', 'المعدة', 'الكبد'], 1, 'يضخ القلب الدم إلى أنحاء الجسم.'),
    const Question('ما أقرب نجم إلى الأرض؟', ['الشمس', 'الشعرى', 'النجم القطبي', 'سيريوس'], 0, 'الشمس هي أقرب نجم إلى كوكب الأرض.'),
    const Question('ما الغاز الذي يحتاجه الإنسان للتنفس؟', ['النيتروجين', 'الأكسجين', 'الهيليوم', 'الهيدروجين'], 1, 'يحتاج الجسم إلى الأكسجين لإنتاج الطاقة.'),
    const Question('كم عدد الكواكب في المجموعة الشمسية؟', ['سبعة', 'ثمانية', 'تسعة', 'عشرة'], 1, 'تضم المجموعة الشمسية ثمانية كواكب.'),
  ]),
  GameCategory('تحدي الرياضيات', 'حساب وتركيز', '➗', const Color(0xFF3984D8), [
    const Question('ما ناتج 12 × 8؟', ['86', '92', '96', '108'], 2, '12 مضروبة في 8 تساوي 96.'),
    const Question('إذا كان معك 50 ريالًا واشتريت شيئًا بـ 18، فكم يتبقى؟', ['22', '28', '32', '38'], 2, '50 ناقص 18 يساوي 32.'),
    const Question('ما العدد التالي: 3، 6، 12، 24، ...؟', ['30', '36', '42', '48'], 3, 'يتضاعف العدد في كل مرة؛ التالي 48.'),
    const Question('كم يساوي ربع العدد 100؟', ['20', '25', '30', '40'], 1, 'ربع 100 يساوي 25.'),
  ]),
  GameCategory('أبطال البيئة', 'نحمي كوكبنا معًا', '🌱', const Color(0xFF42A66B), [
    const Question('أين نضع الورق النظيف لإعادة تدويره؟', ['حاوية الورق', 'حاوية الطعام', 'حاوية الزجاج', 'الشارع'], 0, 'فرز الورق يساعد على إعادة تدويره وتقليل النفايات.'),
    const Question('أي سلوك يوفر الماء؟', ['ترك الصنبور مفتوحًا', 'إصلاح التسرب', 'غسل السيارة يوميًا', 'اللعب بالماء'], 1, 'إصلاح التسرب يمنع هدر كميات كبيرة من الماء.'),
    const Question('ما مصدر الطاقة المتجددة؟', ['الفحم', 'النفط', 'الشمس', 'الغاز'], 2, 'يمكن الاستفادة من ضوء الشمس لإنتاج الطاقة.'),
    const Question('ماذا نفعل عند مغادرة الغرفة؟', ['نترك الأنوار', 'نشغل الأجهزة', 'نطفئ الأنوار', 'نفتح الماء'], 2, 'إطفاء الأنوار غير الضرورية يوفر الطاقة.'),
  ]),
  GameCategory('رحلة حول العالم', 'جغرافيا وتاريخ وتراث', '🌍', const Color(0xFFD65B83), [
    const Question('ما عاصمة اليمن؟', ['عدن', 'تعز', 'صنعاء', 'إب'], 2, 'صنعاء هي العاصمة الدستورية للجمهورية اليمنية.'),
    const Question('في أي قارة تقع مصر؟', ['آسيا', 'أفريقيا', 'أوروبا', 'أمريكا'], 1, 'تقع مصر أساسًا في شمال شرق أفريقيا.'),
    const Question('ما البحر الذي يقع غرب اليمن؟', ['بحر العرب', 'البحر الأحمر', 'الخليج العربي', 'البحر الأسود'], 1, 'يحد البحر الأحمر اليمن من جهة الغرب.'),
    const Question('ما اللغة الرسمية في البرازيل؟', ['الإسبانية', 'البرتغالية', 'الفرنسية', 'الإنجليزية'], 1, 'اللغة الرسمية في البرازيل هي البرتغالية.'),
  ]),
];

class HomePage extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  const HomePage({super.key, required this.isDark, required this.onThemeChanged});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> scores = [];
  @override
  void initState() { super.initState(); _loadScores(); }
  Future<void> _loadScores() async {
    final p = await SharedPreferences.getInstance();
    if (mounted) setState(() => scores = p.getStringList('scores') ?? []);
  }
  Future<void> _saveScore(String name, int score) async {
    final p = await SharedPreferences.getInstance();
    final list = p.getStringList('scores') ?? [];
    list.add('$name|$score|${DateTime.now().millisecondsSinceEpoch}');
    list.sort((a, b) => int.parse(b.split('|')[1]).compareTo(int.parse(a.split('|')[1])));
    if (list.length > 10) list.removeRange(10, list.length);
    await p.setStringList('scores', list);
    if (mounted) setState(() => scores = list);
  }
  void _openGame(GameCategory game) => Navigator.push(context, MaterialPageRoute(builder: (_) => GamePage(game: game, onFinish: _saveScore)));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            'assets/images/pioneers_logo.png',
                            width: 58,
                            height: 58,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const SizedBox(
                              width: 58,
                              height: 58,
                              child: Icon(Icons.school_rounded, color: violet),
                            ),
                          ),
                        ),
                        const SizedBox(width: 11),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TODAY PIONEERS',
                                style: TextStyle(
                                  fontSize: 12,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w900,
                                  color: violet,
                                ),
                              ),
                              Text(
                                'مدينة الألعاب الذكية',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: navy,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _showBoard(context),
                          icon: const Icon(
                            Icons.emoji_events_rounded,
                            color: Color(0xFFE5A72D),
                            size: 29,
                          ),
                        ),
                        IconButton(
                          tooltip: 'الإعدادات والدعم',
                          onPressed: _showSettings,
                          icon: const Icon(Icons.settings_rounded, color: violet),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF17244E), Color(0xFF6555D9)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '🚀  أهلاً بك في عالم العباقرة!',
                            style: TextStyle(
                              color: gold,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            'العب، تعلّم، واصنع\nمستقبلك بالمعرفة',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              height: 1.4,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            'ست ألعاب تفاعلية.. تحديات ممتعة ونقاط تنتظر الأبطال.',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: .85),
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              const Icon(Icons.stars_rounded, color: gold),
                              const SizedBox(width: 6),
                              Text(
                                '${games.length} ألعاب تعليمية متاحة',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'اختر مغامرتك',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: navy,
                            ),
                          ),
                        ),
                        Text(
                          '${games.length} ألعاب',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final game = games[i];
                    return InkWell(
                      onTap: () => _openGame(game),
                      borderRadius: BorderRadius.circular(22),
                      child: Ink(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: game.color.withValues(alpha: .18),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: game.color.withValues(alpha: .07),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 49,
                                height: 49,
                                decoration: BoxDecoration(
                                  color: game.color.withValues(alpha: .12),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Center(
                                  child: Text(
                                    game.emoji,
                                    style: const TextStyle(fontSize: 27),
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    game.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15,
                                      color: navy,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    game.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Text(
                                        'ابدأ اللعب',
                                        style: TextStyle(
                                          color: game.color,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.arrow_back_rounded,
                                        size: 15,
                                        color: game.color,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: games.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 13,
                  crossAxisSpacing: 13,
                  childAspectRatio: 1.03,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 22),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () => _showBoard(context),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFFFF3D7),
                              child: Icon(
                                Icons.emoji_events_rounded,
                                color: Color(0xFFE5A72D),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'لوحة أبطال طلائع الغد',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      color: navy,
                                    ),
                                  ),
                                  Text(
                                    'شاهد أعلى النتائج على هذا الجهاز',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_left_rounded),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'مدارس طلائع الغد الأهلية النموذجية',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: navy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'مهرجان طلائع الغد الثقافي العلمي والإبداعي • 1 يناير 2027',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openContact(String kind) async {
    final Uri uri = kind == 'whatsapp'
        ? Uri.parse('https://wa.me/967734366490')
        : Uri.parse('tg://resolve?phone=967734366490');
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && mounted && kind == 'telegram') {
        await launchUrl(Uri.parse('https://t.me/'), mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح تطبيق التواصل. تأكد من تثبيته.')),
        );
      }
    }
  }

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('الإعدادات والدعم الفني', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode, color: violet),
                  title: const Text('الوضع الداكن', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text('تفعيل المظهر الداكن للتطبيق'),
                  value: widget.isDark,
                  onChanged: (value) {
                    Navigator.pop(sheetContext);
                    widget.onThemeChanged(value);
                  },
                ),
                const Divider(),
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(child: Icon(Icons.code_rounded)),
                  title: Text('مطور البرنامج', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('يحي حميد سقيم'),
                ),
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(child: Icon(Icons.support_agent_rounded)),
                  title: Text('فريق الدعم الفني', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('يسعدنا استقبال استفساراتكم وملاحظاتكم عبر قنوات التواصل.'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _openContact('whatsapp'),
                        icon: const Icon(Icons.chat_rounded),
                        label: const Text('واتساب'),
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C52)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _openContact('telegram'),
                        icon: const Icon(Icons.send_rounded),
                        label: const Text('تليجرام'),
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF258ACB)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('رقم التواصل مخفي ويُستخدم فقط لفتح قنوات التواصل.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showBoard(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '🏆 لوحة الأبطال',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 14),
                if (scores.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text('لا توجد نتائج بعد. كن أول الأبطال وابدأ اللعب!'),
                  )
                else
                  ...scores.asMap().entries.map((entry) {
                    final parts = entry.value.split('|');
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: entry.key == 0
                            ? const Color(0xFFFFF0C8)
                            : const Color(0xFFEDEEFF),
                        child: Text('${entry.key + 1}'),
                      ),
                      title: Text(parts[0]),
                      trailing: Text(
                        '${parts[1]} نقطة',
                        style: const TextStyle(
                          color: violet,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  final GameCategory game;
  final Future<void> Function(String, int) onFinish;
  const GamePage({super.key, required this.game, required this.onFinish});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final nameController = TextEditingController();
  int index = 0, score = 0, seconds = 20, selected = -1, level = 1;
  bool answered = false, finished = false;
  Timer? timer;
  @override
  void initState() { super.initState(); _startTimer(); }
  @override
  void dispose() { timer?.cancel(); nameController.dispose(); super.dispose(); }
  void _startTimer() {
    timer?.cancel(); seconds = 20;
    timer = Timer.periodic(const Duration(seconds: 1), (t) { if (!mounted || answered || finished) { t.cancel(); return; } if (seconds <= 1) { setState(() => seconds = 0); _answer(-1); } else { setState(() => seconds--); } });
  }
  void _answer(int choice) {
    if (answered || finished) return;
    timer?.cancel(); final q = widget.game.questions[index];
    setState(() { selected = choice; answered = true; if (choice == q.answer) score += 10 + seconds ~/ 2; });
  }
  void _next() {
    if (index == widget.game.questions.length - 1) { setState(() => finished = true); timer?.cancel(); return; }
    setState(() { index++; level = index + 1; selected = -1; answered = false; }); _startTimer();
  }
  Future<void> _finish() async {
    final name = nameController.text.trim().isEmpty ? 'بطل مجهول' : nameController.text.trim();
    await widget.onFinish(name, score);
    if (mounted) Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    final q = widget.game.questions[index];
    return Scaffold(appBar: AppBar(title: Text(widget.game.title, style: const TextStyle(fontWeight: FontWeight.w900)), centerTitle: true), body: SafeArea(child: finished ? _result() : Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: (index + 1) / widget.game.questions.length, minHeight: 9, color: widget.game.color, backgroundColor: widget.game.color.withValues(alpha: .12)))), const SizedBox(width: 12), Text('المستوى $level', style: const TextStyle(fontWeight: FontWeight.bold, color: navy))]),
      const SizedBox(height: 18), Row(children: [_stat(Icons.stars_rounded, '$score نقطة', gold), const Spacer(), _stat(Icons.timer_rounded, '$seconds ثانية', seconds <= 5 ? Colors.red : violet)]),
      const SizedBox(height: 25), Container(padding: const EdgeInsets.all(23), decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(24)), child: Column(children: [Text('${widget.game.emoji}  التحدي ${index + 1}', style: const TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(height: 15), Text(q.text, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 21, height: 1.5, fontWeight: FontWeight.w900))])),
      const SizedBox(height: 20), ...List.generate(q.options.length, (i) { final correct = answered && i == q.answer; final wrong = answered && i == selected && i != q.answer; return Padding(padding: const EdgeInsets.only(bottom: 10), child: InkWell(onTap: () => _answer(i), borderRadius: BorderRadius.circular(15), child: Container(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15), decoration: BoxDecoration(color: correct ? const Color(0xFFE0F5E9) : wrong ? const Color(0xFFFFE8E8) : Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: correct ? Colors.green : wrong ? Colors.red : const Color(0xFFE5E7F0), width: correct || wrong ? 1.5 : 1)), child: Row(children: [CircleAvatar(radius: 15, backgroundColor: correct ? Colors.green : wrong ? Colors.red : const Color(0xFFEDEEFF), child: correct ? const Icon(Icons.check, color: Colors.white, size: 17) : wrong ? const Icon(Icons.close, color: Colors.white, size: 17) : Text(String.fromCharCode(65 + i), style: const TextStyle(color: navy, fontWeight: FontWeight.bold))), const SizedBox(width: 12), Expanded(child: Text(q.options[i], style: const TextStyle(fontWeight: FontWeight.bold, color: navy))), if (correct) const Icon(Icons.check_circle, color: Colors.green)])))); }),
      if (answered) ...[const SizedBox(height: 3), Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: const Color(0xFFEDEEFF), borderRadius: BorderRadius.circular(14)), child: Text('${selected == q.answer ? 'إجابة رائعة! 🎉' : selected == -1 ? 'انتهى الوقت!' : 'حاول مرة أخرى في التحدي القادم.'}\n${q.fact}', style: const TextStyle(height: 1.5, color: navy, fontSize: 13))) , const Spacer(), FilledButton(onPressed: _next, style: FilledButton.styleFrom(backgroundColor: violet, padding: const EdgeInsets.all(16)), child: Text(index == widget.game.questions.length - 1 ? 'عرض النتيجة' : 'السؤال التالي  ←', style: const TextStyle(fontWeight: FontWeight.bold))) ] else const Spacer(),
    ]))));
  }
  Widget _stat(IconData icon, String text, Color color) => Container(padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)), child: Row(children: [Icon(icon, color: color, size: 19), const SizedBox(width: 6), Text(text, style: const TextStyle(fontWeight: FontWeight.w900, color: navy))]));
  Widget _result() => Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('🏆', style: TextStyle(fontSize: 70)), const Text('أحسنت يا بطل!', style: TextStyle(fontSize: 27, color: navy, fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text('أنهيت ${widget.game.title}', style: const TextStyle(color: Colors.black54)), const SizedBox(height: 20), Container(padding: const EdgeInsets.all(23), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)), child: Column(children: [const Text('مجموع نقاطك', style: TextStyle(color: Colors.black54)), Text('$score', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: violet)), Text('من ${widget.game.questions.length * 20} نقطة تقريبًا', style: const TextStyle(color: Colors.black45, fontSize: 12))])), const SizedBox(height: 22), TextField(controller: nameController, textAlign: TextAlign.center, maxLength: 20, decoration: InputDecoration(hintText: 'اكتب اسمك لإضافته إلى لوحة الأبطال', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none))), const SizedBox(height: 8), SizedBox(width: double.infinity, child: FilledButton(onPressed: _finish, style: FilledButton.styleFrom(backgroundColor: violet, padding: const EdgeInsets.all(16)), child: const Text('حفظ النتيجة والعودة', style: TextStyle(fontWeight: FontWeight.bold)))), const SizedBox(height: 10), TextButton(onPressed: () { setState(() { index = 0; score = 0; level = 1; finished = false; answered = false; selected = -1; }); _startTimer(); }, child: const Text('العب مرة أخرى'))])));
}
