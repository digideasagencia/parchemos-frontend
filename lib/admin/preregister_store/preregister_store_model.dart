import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'preregister_store_widget.dart' show PreregisterStoreWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';

class PreregisterStoreModel extends FlutterFlowModel<PreregisterStoreWidget> {
  ///  Local state fields for this page.

  LatLng? latlngStore;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for DropDown-typeStore widget.
  String? dropDownTypeStoreValue;
  FormFieldController<String>? dropDownTypeStoreValueController;
  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for personContact widget.
  FocusNode? personContactFocusNode;
  TextEditingController? personContactTextController;
  String? Function(BuildContext, String?)? personContactTextControllerValidator;
  // State field(s) for phoneContact widget.
  FocusNode? phoneContactFocusNode;
  TextEditingController? phoneContactTextController;
  String? Function(BuildContext, String?)? phoneContactTextControllerValidator;
  // State field(s) for SwitchListTile-IsOnline widget.
  bool? switchListTileIsOnlineValue;
  // State field(s) for instagram widget.
  FocusNode? instagramFocusNode;
  TextEditingController? instagramTextController;
  String? Function(BuildContext, String?)? instagramTextControllerValidator;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PreRegisterStoreRecord? newPreregister;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UserRecord>? usersadmin;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    personContactFocusNode?.dispose();
    personContactTextController?.dispose();

    phoneContactFocusNode?.dispose();
    phoneContactTextController?.dispose();

    instagramFocusNode?.dispose();
    instagramTextController?.dispose();
  }
}
