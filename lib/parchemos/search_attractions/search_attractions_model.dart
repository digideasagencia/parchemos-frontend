import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/item_attraction_in_categorie_list_widget.dart';
import '/components/list_empty_widget.dart';
import '/components/search_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'search_attractions_widget.dart' show SearchAttractionsWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SearchAttractionsModel extends FlutterFlowModel<SearchAttractionsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Search component.
  late SearchModel searchModel;

  @override
  void initState(BuildContext context) {
    searchModel = createModel(context, () => SearchModel());
  }

  @override
  void dispose() {
    searchModel.dispose();
  }
}
