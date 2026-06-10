import '/admin/add_subcategories_app/add_subcategories_app_widget.dart';
import '/admin/edit_categories_app/edit_categories_app_widget.dart';
import '/admin/item_preview_panel_store_subategorie/item_preview_panel_store_subategorie_widget.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/components/list_empty_widget.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import 'profile_categorie_app_widget.dart' show ProfileCategorieAppWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class ProfileCategorieAppModel
    extends FlutterFlowModel<ProfileCategorieAppWidget> {
  ///  Local state fields for this page.

  DataCategoriesStruct? categorieSelected;
  void updateCategorieSelectedStruct(Function(DataCategoriesStruct) updateFn) {
    updateFn(categorieSelected ??= DataCategoriesStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
