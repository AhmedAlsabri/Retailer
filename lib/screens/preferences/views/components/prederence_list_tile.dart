import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../constants.dart';

class PreferencesListTile extends StatelessWidget {
  const PreferencesListTile({
    super.key,
    required this.titleText,
    required this.subtitleTxt,
    required this.isActive,
    required this.press,
  });

  final String titleText, subtitleTxt;
  final bool isActive;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      title: Text(
        titleText,
        textAlign: TextAlign.right, // لضبط النص ليظهر من اليمين لليسار
        style: Theme.of(context).textTheme.titleSmall,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: defaultPadding / 2),
        child: Text(
          subtitleTxt,
          textAlign: TextAlign.right, // لضبط النص ليظهر من اليمين لليسار
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(color: Theme.of(context).textTheme.bodyMedium!.color),
        ),
      ),
      trailing: CupertinoSwitch(
        onChanged: (value) {
          press;
        },
        activeTrackColor: primaryColor,
        value: isActive,
      ),
    );
  }
}
