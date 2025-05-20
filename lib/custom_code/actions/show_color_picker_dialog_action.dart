// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:fhorm_admin/flutter_flow/flutter_flow_widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_colorpicker/flutter_colorpicker.dart';

Future showColorPickerDialogAction(
  BuildContext context,
  Future Function(String hexColor)? onColorSelected,
  Color initialColor,
) async {
  Color currentColor = initialColor;

  await showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Choisir une couleur'),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: currentColor,
            onColorChanged: (Color color) {
              currentColor = color;
            },
            pickerAreaHeightPercent: 0.8,
            labelTypes: const [
              ColorLabelType.hex,
              ColorLabelType.rgb,
              ColorLabelType.hsl,
              ColorLabelType.hsv,
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: Text(
              'Annuler',
              style: FlutterFlowTheme.of(context)
                  .titleSmall
                  .override(color: FlutterFlowTheme.of(context).primaryText),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          FFButtonWidget(
            text: "Valider",
            options: FFButtonOptions(
              width: 100,
              height: 40.0,
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              color: FFAppState().primaryColor,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.poppins(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: Colors.white,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
              elevation: 0.0,
              borderRadius: BorderRadius.circular(8.0),
            ),
            onPressed: () {
              String hex = currentColor.toCssString();
              onColorSelected?.call(hex);
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
