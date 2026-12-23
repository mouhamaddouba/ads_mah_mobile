import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';

import '../../values/account_texts.dart';

/// Large calm title of the account tab with an optional round action (notifications).
class AppSettingsHeaderView extends StatelessWidget {
  final String? subtitle;
  final VoidCallback? onNotificationsTap;

  const AppSettingsHeaderView({
    super.key,
    this.subtitle,
    this.onNotificationsTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AccountTexts.of(context);

    final canPop = ModalRoute.of(context)?.canPop ?? false;

    return Row(
      children: [
        if (canPop) ...[
          const AppBackWidget(),
          const SizedBox(width: 4),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                texts.account,
                style: TextStyle(fontSize: 28, height: 1.25, fontWeight: FontWeight.w800, color: scheme.onSurface),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(fontSize: 13, height: 1.4, color: scheme.onSurface.withValues(alpha: 0.5)),
                ),
            ],
          ),
        ),
        if (onNotificationsTap != null)
          AppPressable(
            onTap: onNotificationsTap,
            pressedScale: 0.9,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.surface,
                border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
              ),
              child: Icon(Icons.notifications_none_rounded, size: 22, color: scheme.onSurface.withValues(alpha: 0.75)),
            ),
          ),
      ],
    );
  }
}
