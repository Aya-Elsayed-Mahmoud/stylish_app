import 'package:flutter/material.dart';

/// vertical spacing based on screen height
SizedBox verticalSpace(BuildContext context, double fraction) {
  final height = MediaQuery.of(context).size.height;
  return SizedBox(height: height * fraction);
}

/// horizontal spacing based on screen width
SizedBox horizontalSpace(BuildContext context, double fraction) {
  final width = MediaQuery.of(context).size.width;
  return SizedBox(width: width * fraction);
}
