import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../view_models/about_view_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;
    return Scaffold(
      appBar: AppBar(title: const Text('앱 정보')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 32),
          Center(
            child: Image.asset('assets/logos/movielog_logo.png', width: 84),
          ),
          const SizedBox(height: 24),
          const Text(
            'MovieLog',
            textAlign: TextAlign.center,
            style: AppTextStyles.headline,
          ),
          const SizedBox(height: 8),
          Text(
            '버전 $versionLabel',
            textAlign: TextAlign.center,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('영화 정보 · TMDB', style: AppTextStyles.title),
                const SizedBox(height: 16),
                Image.asset('assets/logos/tmdb_logo.png', width: 120),
                const SizedBox(height: 16),
                const Text(
                  'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 10),
                const SelectableText(
                  'https://www.themoviedb.org',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('오픈소스 라이선스', style: AppTextStyles.title),
          TextButton(
            onPressed: () =>
                showLicensePage(context: context, applicationName: 'MovieLog'),
            child: const Text('Flutter/패키지 라이선스 보기'),
          ),
        ],
      ),
    );
  }
}
