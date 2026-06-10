import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/schema/structs/index.dart';
import '/components/list_empty_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:async';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'panel_new_banner_widget.dart' show PanelNewBannerWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';

class PanelNewBannerModel extends FlutterFlowModel<PanelNewBannerWidget> {
  ///  Local state fields for this page.

  List<ImagesPublicityGeoCashStruct> listAddress = [];
  void addToListAddress(ImagesPublicityGeoCashStruct item) =>
      listAddress.add(item);
  void removeFromListAddress(ImagesPublicityGeoCashStruct item) =>
      listAddress.remove(item);
  void removeAtIndexFromListAddress(int index) => listAddress.removeAt(index);
  void insertAtIndexInListAddress(
          int index, ImagesPublicityGeoCashStruct item) =>
      listAddress.insert(index, item);
  void updateListAddressAtIndex(
          int index, Function(ImagesPublicityGeoCashStruct) updateFn) =>
      listAddress[index] = updateFn(listAddress[index]);

  int loopIndex = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  bool isDataUploading_uploadDataBanner = false;
  FFUploadedFile uploadedLocalFile_uploadDataBanner =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataBanner = '';

  // State field(s) for SwitchListTile-active widget.
  bool? switchListTileActiveValue;
  // State field(s) for startDate widget.
  FocusNode? startDateFocusNode;
  TextEditingController? startDateTextController;
  late MaskTextInputFormatter startDateMask;
  String? Function(BuildContext, String?)? startDateTextControllerValidator;
  // State field(s) for endDate widget.
  FocusNode? endDateFocusNode;
  TextEditingController? endDateTextController;
  late MaskTextInputFormatter endDateMask;
  String? Function(BuildContext, String?)? endDateTextControllerValidator;
  // State field(s) for url widget.
  FocusNode? urlFocusNode;
  TextEditingController? urlTextController;
  String? Function(BuildContext, String?)? urlTextControllerValidator;
  // State field(s) for storeName widget.
  FocusNode? storeNameFocusNode;
  TextEditingController? storeNameTextController;
  String? Function(BuildContext, String?)? storeNameTextControllerValidator;
  // State field(s) for contactPerson widget.
  FocusNode? contactPersonFocusNode;
  TextEditingController? contactPersonTextController;
  String? Function(BuildContext, String?)? contactPersonTextControllerValidator;
  // State field(s) for phone widget.
  FocusNode? phoneFocusNode;
  TextEditingController? phoneTextController;
  String? Function(BuildContext, String?)? phoneTextControllerValidator;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ImagesPublicityRecord? lastNumberImage;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ImagesPublicityRecord? newPublicity;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    startDateFocusNode?.dispose();
    startDateTextController?.dispose();

    endDateFocusNode?.dispose();
    endDateTextController?.dispose();

    urlFocusNode?.dispose();
    urlTextController?.dispose();

    storeNameFocusNode?.dispose();
    storeNameTextController?.dispose();

    contactPersonFocusNode?.dispose();
    contactPersonTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();
  }
}
