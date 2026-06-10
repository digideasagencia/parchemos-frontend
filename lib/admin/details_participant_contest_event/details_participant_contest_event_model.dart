import '/admin/add_vote_contest_event/add_vote_contest_event_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/components/loading_text_widget.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'details_participant_contest_event_widget.dart'
    show DetailsParticipantContestEventWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:octo_image/octo_image.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsParticipantContestEventModel
    extends FlutterFlowModel<DetailsParticipantContestEventWidget> {
  ///  Local state fields for this page.

  DataCategoriesStruct? categorieSelected;
  void updateCategorieSelectedStruct(Function(DataCategoriesStruct) updateFn) {
    updateFn(categorieSelected ??= DataCategoriesStruct());
  }

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Row widget.
  StoresRecord? searchDocumentStore;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  VotesRecord? validateUserVote;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
