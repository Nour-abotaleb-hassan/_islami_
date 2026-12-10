import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../home/main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const List<_IntroPage> _pages = [
    _IntroPage(
      image: AppAssets.welcome,
      title: 'مرحبًا بك في إسلامي',
      detail: 'رفيق يومي للقرآن والذكر والعبادة.',
    ),
    _IntroPage(
      image: AppAssets.quranReading,
      title: 'القرآن الكريم',
      detail: 'تصفّح السور واقرأها بهدوء في أي وقت.',
    ),
    _IntroPage(
      image: AppAssets.sebhaBooks,
      title: 'سبحة وذكر',
      detail: 'تابع تسبيحك وانتقل للذكر التالي كل ٣٣ تسبيحة.',
    ),
    _IntroPage(
      image: AppAssets.kaaba,
      title: 'ابدأ رحلتك',
      detail: 'أوقات الصلاة والراديو متاحان كواجهات تجريبية.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openApp() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const MainShell()),
    );
  }

  void _nextPage() {
    if (_page == _pages.length - 1) {
      _openApp();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
          child: Column(
            children: [
              SizedBox(
                height: 58,
                child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (value) => setState(() => _page = value),
                  itemBuilder: (context, index) =>
                      _IntroSlide(page: _pages[index]),
                ),
              ),
              Semantics(
                label: 'صفحة ${_page + 1} من ${_pages.length}',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 7,
                      width: index == _page ? 24 : 7,
                      decoration: BoxDecoration(
                        color: index == _page
                            ? AppColors.gold
                            : AppColors.divider,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  TextButton(
                    onPressed: _openApp,
                    child: const Text(
                      'تخطي',
                      style: TextStyle(color: AppColors.mutedText),
                    ),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: _nextPage,
                    icon: Icon(
                      _page == _pages.length - 1
                          ? Icons.check
                          : Icons.arrow_forward,
                    ),
                    label: Text(_page == _pages.length - 1 ? 'ابدأ' : 'التالي'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroSlide extends StatelessWidget {
  const _IntroSlide({required this.page});

  final _IntroPage page;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        children: [
          const SizedBox(height: 20),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                page.image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.mosque, color: AppColors.gold, size: 120),
                ),
              ),
            ),
          ),
          const SizedBox(height: 26),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.gold,
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            page.detail,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.mutedText, fontSize: 15),
          ),
          SizedBox(height: constraints.maxHeight < 540 ? 8 : 22),
        ],
      ),
    );
  }
}

class _IntroPage {
  const _IntroPage({
    required this.image,
    required this.title,
    required this.detail,
  });

  final String image;
  final String title;
  final String detail;
}
