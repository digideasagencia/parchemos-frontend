import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import 'edit_subcategories_app_widget.dart' show EditSubcategoriesAppWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditSubcategoriesAppModel
    extends FlutterFlowModel<EditSubcategoriesAppWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for subcategorieName widget.
  FocusNode? subcategorieNameFocusNode;
  TextEditingController? subcategorieNameTextController;
  String? Function(BuildContext, String?)?
      subcategorieNameTextControllerValidator;
  bool isDataUploading_uploadDataUploadIconSubctaegorieEdit = false;
  FFUploadedFile uploadedLocalFile_uploadDataUploadIconSubctaegorieEdit =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataUploadIconSubctaegorieEdit = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    subcategorieNameFocusNode?.dispose();
    subcategorieNameTextController?.dispose();
  }
}
