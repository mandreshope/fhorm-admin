// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class LoadingProgressWidget extends StatefulWidget {
  const LoadingProgressWidget({
    super.key,
    this.width,
    this.height,
    this.color,
    this.value,
  });

  final double? width;
  final double? height;
  final Color? color;
  final double? value;

  @override
  State<LoadingProgressWidget> createState() => _LoadingProgressWidgetState();
}

class _LoadingProgressWidgetState extends State<LoadingProgressWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? 20,
      width: widget.width ?? 20,
      child: CircularProgressIndicator(
        value: widget.value,
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(
            widget.color ?? FFAppState().primaryColor),
      ),
    );
  }
}
