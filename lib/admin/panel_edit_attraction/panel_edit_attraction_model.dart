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
import 'panel_edit_attraction_widget.dart' show PanelEditAttractionWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:provider/provider.dart';

class PanelEditAttractionModel
    extends FlutterFlowModel<PanelEditAttractionWidget> {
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
  bool isDataUploading_uploadDataDa42EditCover = false;
  FFUploadedFile uploadedLocalFile_uploadDataDa42EditCover =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDa42EditCover = '';

  bool isDataUploading_uploadDataDa42345 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataDa42345 = [];
  List<String> uploadedFileUrls_uploadDataDa42345 = [];

  // State field(s) for contactPerson widget.
  FocusNode? contactPersonFocusNode;
  TextEditingController? contactPersonTextController;
  String? Function(BuildContext, String?)? contactPersonTextControllerValidator;
  // State field(s) for whatsapp widget.
  FocusNode? whatsappFocusNode;
  TextEditingController? whatsappTextController;
  String? Function(BuildContext, String?)? whatsappTextControllerValidator;
  // State field(s) for DropDown-categorie widget.
  String? dropDownCategorieValue;
  FormFieldController<String>? dropDownCategorieValueController;
  // State field(s) for DropDown-subcategories widget.
  List<String>? dropDownSubcategoriesValue;
  FormFieldController<List<String>>? dropDownSubcategoriesValueController;
  // State field(s) for minAge widget.
  FocusNode? minAgeFocusNode;
  TextEditingController? minAgeTextController;
  String? Function(BuildContext, String?)? minAgeTextControllerValidator;
  // State field(s) for DescriptionSchedule widget.
  FocusNode? descriptionScheduleFocusNode;
  TextEditingController? descriptionScheduleTextController;
  String? Function(BuildContext, String?)?
      descriptionScheduleTextControllerValidator;
  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // State field(s) for AddressPointReference widget.
  FocusNode? addressPointReferenceFocusNode;
  TextEditingController? addressPointReferenceTextController;
  String? Function(BuildContext, String?)?
      addressPointReferenceTextControllerValidator;
  // State field(s) for SwitchListTile-parking widget.
  bool? switchListTileParkingValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    contactPersonFocusNode?.dispose();
    contactPersonTextController?.dispose();

    whatsappFocusNode?.dispose();
    whatsappTextController?.dispose();

    minAgeFocusNode?.dispose();
    minAgeTextController?.dispose();

    descriptionScheduleFocusNode?.dispose();
    descriptionScheduleTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    addressPointReferenceFocusNode?.dispose();
    addressPointReferenceTextController?.dispose();
  }
}
