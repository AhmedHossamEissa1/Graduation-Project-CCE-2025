import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';

void customScaffold(BuildContext context,
    {required String message, ContentType? contentType = ContentType.warning}) {
  final snackBar = SnackBar(
    width: double.infinity,
    duration: const Duration(seconds: 3),
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    backgroundColor: Colors.transparent,
    content: AwesomeSnackbarContent(
      title: S.of(context).Warning,
      message: message,
      contentType: ContentType.warning,
      titleTextStyle: Styles.textStyle20,
      messageTextStyle: Styles.textStyle16Regular,
    ),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}
