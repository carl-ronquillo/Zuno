import 'package:material_ui/material_ui.dart';
import 'package:zuno/core/theme/zuno_tokens.dart';
import 'package:zuno/features/coach/side_coach_sheet.dart';

/// Full-screen Coach Uno chat route (`/coach`).
final class CoachChatScreen extends StatelessWidget {
  const CoachChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = ZunoColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Coach Uno',
          style: ZunoTextStyles.headingLarge(colors.text),
        ),
      ),
      body: const CoachChatPanel(currentRoute: '/coach'),
    );
  }
}
