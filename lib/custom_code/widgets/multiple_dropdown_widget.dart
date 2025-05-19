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

import 'index.dart'; // Imports other custom widgets

import '../../flutter_flow/form_field_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/scheduler.dart';

class MultipleDropdownWidget extends StatefulWidget {
  const MultipleDropdownWidget({
    super.key,
    this.hintText,
    this.searchHintText,
    required this.options,
    this.optionLabels,
    this.onChanged,
    this.icon,
    this.width,
    this.height,
    this.maxHeight,
    this.fillColor,
    this.searchCursorColor,
    required this.elevation,
    required this.borderWidth,
    required this.borderRadius,
    required this.borderColor,
    required this.hidesUnderline,
    required this.disabled,
    required this.isOverButton,
    required this.isSearchable,
    this.labelText,
    this.selectedValue,
  });

  final String? hintText;
  final String? searchHintText;
  final List<int> options;
  final List<String>? optionLabels;
  final Function(List<int>)? onChanged;
  final Widget? icon;
  final double? width;
  final double? height;
  final double? maxHeight;
  final Color? fillColor;
  final Color? searchCursorColor;
  final double elevation;
  final double borderWidth;
  final double borderRadius;
  final Color borderColor;
  final bool hidesUnderline;
  final bool disabled;
  final bool isOverButton;
  final bool isSearchable;
  final String? labelText;
  final List<int>? selectedValue;

  @override
  State<MultipleDropdownWidget> createState() => _MultipleDropdownWidgetState();
}

class _MultipleDropdownWidgetState extends State<MultipleDropdownWidget> {
  late Set<int> selectedValues;
  final TextEditingController _textEditingController = TextEditingController();

  Map<int, String> get optionLabels => Map.fromEntries(
        widget.options.asMap().entries.map(
              (option) => MapEntry(
                option.value,
                widget.optionLabels == null ||
                        widget.optionLabels!.length < option.key + 1
                    ? option.value.toString()
                    : widget.optionLabels![option.key],
              ),
            ),
      );

  String _optionLabel(int option) {
    final index = widget.options.indexOf(option);
    if (widget.optionLabels != null && index < widget.optionLabels!.length) {
      return widget.optionLabels![index];
    }
    return option.toString();
  }

  TextStyle get _textStyle => FlutterFlowTheme.of(context).bodyMedium.override(
        font: GoogleFonts.poppins(),
        letterSpacing: 0.0,
        fontWeight: FontWeight.normal,
      );

  TextStyle get _searchTextStyle =>
      FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.poppins(),
            letterSpacing: 0.0,
          );

  Set<int> get currentValues {
    return widget.options.toSet().intersection(selectedValues);
  }

  @override
  void initState() {
    super.initState();
    selectedValues = widget.selectedValue?.toSet() ?? {};
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(
            color: widget.borderColor,
            width: widget.borderWidth,
          ),
          color: widget.fillColor,
        ),
        child: Padding(
          padding: _useDropdown2() ? EdgeInsets.zero : _horizontalMargin,
          child: widget.hidesUnderline
              ? DropdownButtonHideUnderline(child: _buildDropdownWidget())
              : _buildDropdownWidget(),
        ),
      ),
    );
  }

  EdgeInsets get _horizontalMargin =>
      const EdgeInsets.symmetric(horizontal: 12.0);

  bool _useDropdown2() =>
      widget.isSearchable || !widget.isOverButton || widget.maxHeight != null;

  Widget _buildDropdownWidget() =>
      _useDropdown2() ? _buildDropdown() : _buildLegacyDropdown();

  Widget _buildLegacyDropdown() {
    return DropdownButtonFormField<int>(
      value: selectedValues.isNotEmpty ? selectedValues.first : null,
      hint: widget.hintText != null
          ? Text(widget.hintText!, style: _textStyle)
          : null,
      items: widget.options.map((int option) {
        return DropdownMenuItem<int>(
          value: option,
          child: Padding(
            padding: _useDropdown2() ? _horizontalMargin : EdgeInsets.zero,
            child: Text(_optionLabel(option), style: _textStyle),
          ),
        );
      }).toList(),
      elevation: widget.elevation.toInt(),
      onChanged: widget.disabled
          ? null
          : (value) {
              if (value == null) return;
              widget.onChanged?.call([value]);
            },
      icon: widget.icon,
      isExpanded: true,
      dropdownColor: widget.fillColor,
      focusColor: Colors.transparent,
      decoration: InputDecoration(
        labelText: widget.labelText,
        labelStyle: _textStyle,
        border: widget.hidesUnderline
            ? InputBorder.none
            : const UnderlineInputBorder(),
      ),
    );
  }

  Text? _createHintText() => widget.hintText != null
      ? Text(widget.hintText!, style: _textStyle)
      : null;

  Widget _buildDropdown() {
    return DropdownButton2<int>(
      value: selectedValues.firstOrNull,
      isExpanded: true,
      items: _buildMultiselectItems(),
      onChanged: widget.disabled
          ? null
          : (_) {
              widget.onChanged?.call(selectedValues.toList());
            },
      hint: _createHintText(),
      iconStyleData: widget.icon != null
          ? IconStyleData(icon: widget.icon!)
          : const IconStyleData(),
      buttonStyleData: ButtonStyleData(
        elevation: widget.elevation.toInt(),
        overlayColor: WidgetStateProperty.resolveWith<Color?>((states) =>
            states.contains(WidgetState.focused) ? Colors.transparent : null),
        padding: _horizontalMargin,
      ),
      menuItemStyleData: const MenuItemStyleData(padding: EdgeInsets.zero),
      dropdownStyleData: DropdownStyleData(
        elevation: widget.elevation.toInt(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.0),
          color: widget.fillColor,
        ),
        isOverButton: widget.isOverButton,
        offset: Offset.zero,
        maxHeight: widget.maxHeight,
        padding: EdgeInsets.zero,
      ),
      selectedItemBuilder: (context) => widget.options
          .map(
            (item) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  currentValues
                      .where((v) => optionLabels.containsKey(v))
                      .map((v) => optionLabels[v])
                      .join(', '),
                  style: _textStyle,
                )),
          )
          .toList(),
      dropdownSearchData: widget.isSearchable
          ? DropdownSearchData<int>(
              searchController: _textEditingController,
              searchInnerWidgetHeight: 50,
              searchInnerWidget: Padding(
                padding: const EdgeInsets.all(8),
                child: TextFormField(
                  maxLines: 5,
                  minLines: 1,
                  controller: _textEditingController,
                  cursorColor: widget.searchCursorColor,
                  style: _searchTextStyle,
                  decoration: InputDecoration(
                    hintText: widget.searchHintText,
                    hintStyle: _textStyle,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ),
              ),
              searchMatchFn: (item, searchValue) {
                if (item.value == null) return false;
                return (_optionLabel(item.value!))
                    .toLowerCase()
                    .contains(searchValue.toLowerCase());
              },
            )
          : null,
      onMenuStateChange: (isOpen) {
        if (!isOpen) _textEditingController.clear();
      },
    );
  }

  List<DropdownMenuItem<int>> _buildMultiselectItems() {
    return widget.options.map((int item) {
      return DropdownMenuItem<int>(
        value: item,
        enabled: false,
        child: StatefulBuilder(
          builder: (context, menuSetState) {
            final isSelected = selectedValues.contains(item);
            return InkWell(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedValues.remove(item);
                  } else {
                    selectedValues.add(item);
                  }
                });
                menuSetState(() {});
                widget.onChanged?.call(selectedValues.toList());
              },
              child: Container(
                height: double.infinity,
                padding: _horizontalMargin,
                child: Row(
                  children: [
                    Icon(
                      isSelected
                          ? Icons.check_box_outlined
                          : Icons.check_box_outline_blank,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        _optionLabel(item),
                        style: _textStyle,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }).toList();
  }
}
