import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/core/widgets/zuno_loading.dart';

/// Displays bundled offline legal markdown documents strictly with Flutter Text
/// widgets (zero HTML/WebView risk).
final class LegalViewerScreen extends StatelessWidget {
  const LegalViewerScreen({super.key, required this.docType});

  final String docType; // 'terms' or 'privacy'

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    final isTerms = docType == 'terms';
    final assetPath = isTerms
        ? 'assets/legal/terms.md'
        : 'assets/legal/privacy.md';
    final title = isTerms ? 'TERMS & CONDITIONS' : 'PRIVACY POLICY';

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(title, style: ZunoTextStyles.headingLarge(colors.text)),
      ),
      body: FutureBuilder<String>(
        future: rootBundle.loadString(assetPath),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: DotScanner());
          final lines = snap.data!.split('\n');
          return ListView(
            padding: const EdgeInsets.all(ZunoSpacing.s16),
            children: <Widget>[
              for (final raw in lines)
                if (raw.startsWith('# '))
                  Padding(
                    padding: const EdgeInsets.only(bottom: ZunoSpacing.s12),
                    child: Text(
                      raw.substring(2),
                      style: ZunoTextStyles.headingLarge(colors.text),
                    ),
                  )
                else if (raw.startsWith('## '))
                  Padding(
                    padding: const EdgeInsets.only(
                      top: ZunoSpacing.s16,
                      bottom: ZunoSpacing.s8,
                    ),
                    child: Text(
                      raw.substring(3),
                      style: ZunoTextStyles.headingMedium(colors.accentText),
                    ),
                  )
                else if (raw.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: ZunoSpacing.s8),
                    child: Text(
                      raw,
                      style: ZunoTextStyles.bodyMedium(colors.text),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
