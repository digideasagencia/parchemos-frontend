import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'add_participant_contest_event_widget.dart'
    show AddParticipantContestEventWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddParticipantContestEventModel
    extends FlutterFlowModel<AddParticipantContestEventWidget> {
  ///  Local state fields for this component.

  StoresRecord? storeSelected;

  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDown-store widget.
  String? dropDownStoreValue;
  FormFieldController<String>? dropDownStoreValueController;
  // Stores action output result for [Backend Call - Read Document] action in DropDown-store widget.
  StoresRecord? readStore;
  // State field(s) for textfield-startCode widget.
  FocusNode? textfieldStartCodeFocusNode;
  TextEditingController? textfieldStartCodeTextController;
  String? Function(BuildContext, String?)?
      textfieldStartCodeTextControllerValidator;
  // State field(s) for textfield-endCode widget.
  FocusNode? textfieldEndCodeFocusNode;
  TextEditingController? textfieldEndCodeTextController;
  String? Function(BuildContext, String?)?
      textfieldEndCodeTextControllerValidator;
  // State field(s) for textfield-numberAward widget.
  FocusNode? textfieldNumberAwardFocusNode;
  TextEditingController? textfieldNumberAwardTextController;
  String? Function(BuildContext, String?)?
      textfieldNumberAwardTextControllerValidator;
  bool isDataUploading_uploadDataProduct = false;
  FFUploadedFile uploadedLocalFile_uploadDataProduct =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataProduct = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textfieldStartCodeFocusNode?.dispose();
    textfieldStartCodeTextController?.dispose();

    textfieldEndCodeFocusNode?.dispose();
    textfieldEndCodeTextController?.dispose();

    textfieldNumberAwardFocusNode?.dispose();
    textfieldNumberAwardTextController?.dispose();
  }
}
