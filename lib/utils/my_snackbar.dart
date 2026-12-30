import 'package:material_ui/material_ui.dart';

void showMySnackBar({
  required BuildContext context,
  required String message,
  Color color = Colors.black,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 2),
    ),
  );
}
