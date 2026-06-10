import '/admin/add_categorie/add_categorie_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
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
import 'panel_edit_store_widget.dart' show PanelEditStoreWidget;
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

class PanelEditStoreModel extends FlutterFlowModel<PanelEditStoreWidget> {
  ///  Local state fields for this page.

  List<DataCategoriesStruct> categories = [];
  void addToCategories(DataCategoriesStruct item) => categories.add(item);
  void removeFromCategories(DataCategoriesStruct item) =>
      categories.remove(item);
  void removeAtIndexFromCategories(int index) => categories.removeAt(index);
  void insertAtIndexInCategories(int index, DataCategoriesStruct item) =>
      categories.insert(index, item);
  void updateCategoriesAtIndex(
          int index, Function(DataCategoriesStruct) updateFn) =>
      categories[index] = updateFn(categories[index]);

  bool isOnline = false;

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
  // State field(s) for DropDown-categorie widget.
  String? dropDownCategorieValue;
  FormFieldController<String>? dropDownCategorieValueController;
  // State field(s) for DropDown-subcategories widget.
  List<String>? dropDownSubcategoriesValue;
  FormFieldController<List<String>>? dropDownSubcategoriesValueController;
  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for PriceDelivery widget.
  FocusNode? priceDeliveryFocusNode;
  TextEditingController? priceDeliveryTextController;
  String? Function(BuildContext, String?)? priceDeliveryTextControllerValidator;
  // State field(s) for timeDelivery widget.
  FocusNode? timeDeliveryFocusNode;
  TextEditingController? timeDeliveryTextController;
  String? Function(BuildContext, String?)? timeDeliveryTextControllerValidator;
  bool isDataUploading_uploadDataDaLogoEdit = false;
  FFUploadedFile uploadedLocalFile_uploadDataDaLogoEdit =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDaLogoEdit = '';

  bool isDataUploading_uploadDataDa4244Edit = false;
  FFUploadedFile uploadedLocalFile_uploadDataDa4244Edit =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDa4244Edit = '';

  // State field(s) for whatsapp widget.
  FocusNode? whatsappFocusNode;
  TextEditingController? whatsappTextController;
  String? Function(BuildContext, String?)? whatsappTextControllerValidator;
  // State field(s) for instagram widget.
  FocusNode? instagramFocusNode;
  TextEditingController? instagramTextController;
  String? Function(BuildContext, String?)? instagramTextControllerValidator;
  // State field(s) for schedule widget.
  FocusNode? scheduleFocusNode;
  TextEditingController? scheduleTextController;
  String? Function(BuildContext, String?)? scheduleTextControllerValidator;
  // State field(s) for SwitchListTile-IsOnline widget.
  bool? switchListTileIsOnlineValue;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();
  // Stores action output result for [Bottom Sheet - AddCategorie] action in Button widget.
  DataCategoriesStruct? newCategorie;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    priceDeliveryFocusNode?.dispose();
    priceDeliveryTextController?.dispose();

    timeDeliveryFocusNode?.dispose();
    timeDeliveryTextController?.dispose();

    whatsappFocusNode?.dispose();
    whatsappTextController?.dispose();

    instagramFocusNode?.dispose();
    instagramTextController?.dispose();

    scheduleFocusNode?.dispose();
    scheduleTextController?.dispose();
  }
}
