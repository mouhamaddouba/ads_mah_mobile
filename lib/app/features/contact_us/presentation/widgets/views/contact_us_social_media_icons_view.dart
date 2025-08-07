import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class ContactUsSocialMediaIconsView extends StatelessWidget {
  const ContactUsSocialMediaIconsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Facebook
        AppIconWidget(
          iconData: Icons.facebook_outlined,
          color: context.theme.colorScheme.primary,
          onTap: () {},
        ),

        // Youtube
        AppIconWidget(
          iconData: FontAwesomeIcons.youtube,
          color: context.theme.colorScheme.primary,
          onTap: () {},
        ),

        // Gmail
        AppIconWidget(
          iconData: MdiIcons.gmail,
          color: context.theme.colorScheme.primary,
          onTap: () {},
        ),

        // Linkedin
        AppIconWidget(
          iconData: MdiIcons.linkedin,
          color: context.theme.colorScheme.primary,
          onTap: () {},
        ),

        // Telegram
        AppIconWidget(
          iconData: FontAwesomeIcons.telegram,
          color: context.theme.colorScheme.primary,
          onTap: () {},
        ),
      ],
    );
  }
}
