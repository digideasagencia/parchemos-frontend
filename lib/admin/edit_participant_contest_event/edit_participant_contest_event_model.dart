import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import 'edit_participant_contest_event_widget.dart'
    show EditParticipantContestEventWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditParticipantContestEventModel
    extends FlutterFlowModel<EditParticipantContestEventWidget> {
  ///  Local state fields for this component.

  StoresRecord? storeSelected;

  ///  State fields for stateful widgets in this component.

  // State field(s) for textfield-numberAward widget.
  FocusNode? textfieldNumberAwardFocusNode;
  TextEditingController? textfieldNumberAwardTextController;
  String? Function(BuildContext, String?)?
      textfieldNumberAwardTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textfieldNumberAwardFocusNode?.dispose();
    textfieldNumberAwardTextController?.dispose();
  }
}
