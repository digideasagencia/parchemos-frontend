import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'panel_new_event_widget.dart' show PanelNewEventWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';

class PanelNewEventModel extends FlutterFlowModel<PanelNewEventWidget> {
  ///  Local state fields for this page.

  LatLng? latlngStore;

  List<String> images = [];
  void addToImages(String item) => images.add(item);
  void removeFromImages(String item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, String item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(String) updateFn) =>
      images[index] = updateFn(images[index]);

  List<String> imagesBlurHash = [];
  void addToImagesBlurHash(String item) => imagesBlurHash.add(item);
  void removeFromImagesBlurHash(String item) => imagesBlurHash.remove(item);
  void removeAtIndexFromImagesBlurHash(int index) =>
      imagesBlurHash.removeAt(index);
  void insertAtIndexInImagesBlurHash(int index, String item) =>
      imagesBlurHash.insert(index, item);
  void updateImagesBlurHashAtIndex(int index, Function(String) updateFn) =>
      imagesBlurHash[index] = updateFn(imagesBlurHash[index]);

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
  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for DropDown-status widget.
  StatusContestEvents? dropDownStatusValue;
  FormFieldController<StatusContestEvents>? dropDownStatusValueController;
  // State field(s) for textfield-startDate widget.
  FocusNode? textfieldStartDateFocusNode;
  TextEditingController? textfieldStartDateTextController;
  late MaskTextInputFormatter textfieldStartDateMask;
  String? Function(BuildContext, String?)?
      textfieldStartDateTextControllerValidator;
  // State field(s) for textfield-endDate widget.
  FocusNode? textfieldEndDateFocusNode;
  TextEditingController? textfieldEndDateTextController;
  late MaskTextInputFormatter textfieldEndDateMask;
  String? Function(BuildContext, String?)?
      textfieldEndDateTextControllerValidator;
  // State field(s) for Switch-requestCode widget.
  bool? switchRequestCodeValue;
  bool isDataUploading_uploadDataBanner = false;
  FFUploadedFile uploadedLocalFile_uploadDataBanner =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataBanner = '';

  bool isDataUploading_uploadDataCover = false;
  FFUploadedFile uploadedLocalFile_uploadDataCover =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataCover = '';

  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for ratio widget.
  FocusNode? ratioFocusNode;
  TextEditingController? ratioTextController;
  String? Function(BuildContext, String?)? ratioTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    textfieldStartDateFocusNode?.dispose();
    textfieldStartDateTextController?.dispose();

    textfieldEndDateFocusNode?.dispose();
    textfieldEndDateTextController?.dispose();

    ratioFocusNode?.dispose();
    ratioTextController?.dispose();
  }
}
