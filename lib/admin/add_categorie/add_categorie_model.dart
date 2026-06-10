import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'add_categorie_widget.dart' show AddCategorieWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddCategorieModel extends FlutterFlowModel<AddCategorieWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for categorieName widget.
  FocusNode? categorieNameFocusNode;
  TextEditingController? categorieNameTextController;
  String? Function(BuildContext, String?)? categorieNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    categorieNameFocusNode?.dispose();
    categorieNameTextController?.dispose();
  }
}
