import "package:cupertino_ui/cupertino_ui.dart";
import "package:flutter/gestures.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../theme/app_theme.dart";
import "../utils/context_extensions.dart";
import "../utils/launch_url_util.dart";

class TextAndUrl extends ConsumerWidget {
  const TextAndUrl(this.url, this.text, {super.key, this.scaleText = true});

  final String url;
  final String text;
  final bool scaleText;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text.rich(
        TextSpan(
          text: text,
          style: const TextStyle(fontWeight: FontWeight.bold),
          children: [
            TextSpan(
              text: url.replaceFirst("https://", " www."),
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.primary,
                decoration: TextDecoration.underline,
                decorationColor: context.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
              recognizer: TapGestureRecognizer()..onTap = () => ref.launch(url),
            ),
          ],
        ),
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
        textScaler: !scaleText ? context.textScaler.clamp(maxScaleFactor: 1) : null,
      ),
    );
  }
}
