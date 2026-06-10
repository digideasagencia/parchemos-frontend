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
import 'edit_categories_app_widget.dart' show EditCategoriesAppWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditCategoriesAppModel extends FlutterFlowModel<EditCategoriesAppWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for categorieName widget.
  FocusNode? categorieNameFocusNode;
  TextEditingController? categorieNameTextController;
  String? Function(BuildContext, String?)? categorieNameTextControllerValidator;
  bool isDataUploading_uploadDataUploadIconEdit = false;
  FFUploadedFile uploadedLocalFile_uploadDataUploadIconEdit =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataUploadIconEdit = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    categorieNameFocusNode?.dispose();
    categorieNameTextController?.dispose();
  }
}
