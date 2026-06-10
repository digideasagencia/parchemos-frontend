import '/admin/add_participant_contest_event/add_participant_contest_event_widget.dart';
import '/admin/add_vote_contest_event/add_vote_contest_event_widget.dart';
import '/admin/edit_participant_contest_event/edit_participant_contest_event_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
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
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'details_contest_event_widget.dart' show DetailsContestEventWidget;
import 'package:map_launcher/map_launcher.dart' as $ml;
import 'package:sticky_headers/sticky_headers.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:octo_image/octo_image.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class DetailsContestEventModel
    extends FlutterFlowModel<DetailsContestEventWidget> {
  ///  Local state fields for this page.

  DataCategoriesStruct? categorieSelected;
  void updateCategorieSelectedStruct(Function(DataCategoriesStruct) updateFn) {
    updateFn(categorieSelected ??= DataCategoriesStruct());
  }

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Close Contest Event)] action in IconButton widget.
  ApiCallResponse? resultApiCloseContestEvent;
  // Stores action output result for [Bottom Sheet - AddParticipantContestEvent] action in IconButton-addParticipant widget.
  bool? newParticipanSuccess;
  Completer<int>? firestoreRequestCompleter2;
  Completer<int>? firestoreRequestCompleter1;
  // State field(s) for ListView-ParticipantsUser widget.

  PagingController<DocumentSnapshot?, ParticipantsRecord>?
      listViewParticipantsUserPagingController;
  Query? listViewParticipantsUserPagingQuery;
  List<StreamSubscription?> listViewParticipantsUserStreamSubscriptions = [];

  // Stores action output result for [Firestore Query - Query a collection] action in Button-vote widget.
  VotesRecord? validateUserVote;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    listViewParticipantsUserStreamSubscriptions.forEach((s) => s?.cancel());
    listViewParticipantsUserPagingController?.dispose();
  }

  /// Additional helper methods.
  Future waitForFirestoreRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForFirestoreRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = firestoreRequestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<DocumentSnapshot?, ParticipantsRecord>
      setListViewParticipantsUserController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewParticipantsUserPagingController ??=
        _createListViewParticipantsUserController(query, parent);
    if (listViewParticipantsUserPagingQuery != query) {
      listViewParticipantsUserPagingQuery = query;
      listViewParticipantsUserPagingController?.refresh();
    }
    return listViewParticipantsUserPagingController!;
  }

  PagingController<DocumentSnapshot?, ParticipantsRecord>
      _createListViewParticipantsUserController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, ParticipantsRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryParticipantsRecordPage(
          parent: parent,
          queryBuilder: (_) => listViewParticipantsUserPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewParticipantsUserStreamSubscriptions,
          controller: controller,
          pageSize: 10,
          isStream: true,
        ),
      );
  }
}
