import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'add_vote_contest_event_widget.dart' show AddVoteContestEventWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:octo_image/octo_image.dart';
import 'package:provider/provider.dart';

class AddVoteContestEventModel
    extends FlutterFlowModel<AddVoteContestEventWidget> {
  ///  Local state fields for this component.

  StoresRecord? storeSelected;

  ///  State fields for stateful widgets in this component.

  // State field(s) for textfield-code widget.
  FocusNode? textfieldCodeFocusNode;
  TextEditingController? textfieldCodeTextController;
  String? Function(BuildContext, String?)? textfieldCodeTextControllerValidator;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // State field(s) for Note widget.
  FocusNode? noteFocusNode;
  TextEditingController? noteTextController;
  String? Function(BuildContext, String?)? noteTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  VotesRecord? searchVoteCodeTicket;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  VotesRecord? searchVoteNoCodeTicket;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textfieldCodeFocusNode?.dispose();
    textfieldCodeTextController?.dispose();

    noteFocusNode?.dispose();
    noteTextController?.dispose();
  }
}
