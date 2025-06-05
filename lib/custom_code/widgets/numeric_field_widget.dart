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

import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class NumericFieldWidget extends StatefulWidget {
  const NumericFieldWidget({
    super.key,
    this.width,
    this.height,
    this.onChange,
    this.hintText,
    this.value,
  });

  final double? width;
  final double? height;
  final Future Function(String? value)? onChange;
  final String? hintText;
  final String? value;

  @override
  State<NumericFieldWidget> createState() => _NumericFieldWidgetState();
}

class _NumericFieldWidgetState extends State<NumericFieldWidget> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.value);
    controller.addListener(_onChange);
  }

  _onChange() {
    widget.onChange?.call(controller.text);
  }

  @override
  void dispose() {
    super.dispose();
    controller.removeListener(_onChange);
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(),
      child: Container(
        width: double.infinity,
        child: TextFormField(
          controller: controller,
          autofocus: false,
          obscureText: false,
          decoration: InputDecoration(
            isDense: true,
            suffixIcon: Column(
              children: [
                GestureDetector(
                    onTap: () {
                      final val = num.parse(controller.text) + 1;
                      controller.text = val.toStringAsFixed(0);
                    },
                    child: Icon(Icons.arrow_drop_up, size: 20)),
                GestureDetector(
                    onTap: () {
                      final val = num.parse(controller.text) - 1;
                      controller.text = val.toStringAsFixed(0);
                    },
                    child: Icon(Icons.arrow_drop_down, size: 20)),
              ],
            ),
            labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
            hintText: widget.hintText,
            hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Color(0x00000000),
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Color(0x00000000),
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).error,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).error,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            filled: true,
            fillColor: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.poppins(
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
          maxLines: null,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          cursorColor: FlutterFlowTheme.of(context).primaryText,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('^[0-9\\-.]+\$'))
          ],
        ),
      ),
    );
  }
}
