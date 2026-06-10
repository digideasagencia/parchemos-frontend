import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/components/list_empty_widget.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/custom_functions.dart' as functions;
import 'panel_new_product_widget.dart' show PanelNewProductWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class PanelNewProductModel extends FlutterFlowModel<PanelNewProductWidget> {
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

  List<String> imagesUrl = [];
  void addToImagesUrl(String item) => imagesUrl.add(item);
  void removeFromImagesUrl(String item) => imagesUrl.remove(item);
  void removeAtIndexFromImagesUrl(int index) => imagesUrl.removeAt(index);
  void insertAtIndexInImagesUrl(int index, String item) =>
      imagesUrl.insert(index, item);
  void updateImagesUrlAtIndex(int index, Function(String) updateFn) =>
      imagesUrl[index] = updateFn(imagesUrl[index]);

  List<String> imagesBlurhash = [];
  void addToImagesBlurhash(String item) => imagesBlurhash.add(item);
  void removeFromImagesBlurhash(String item) => imagesBlurhash.remove(item);
  void removeAtIndexFromImagesBlurhash(int index) =>
      imagesBlurhash.removeAt(index);
  void insertAtIndexInImagesBlurhash(int index, String item) =>
      imagesBlurhash.insert(index, item);
  void updateImagesBlurhashAtIndex(int index, Function(String) updateFn) =>
      imagesBlurhash[index] = updateFn(imagesBlurhash[index]);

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
  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  bool isDataUploading_uploadDataImages = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataImages = [];
  List<String> uploadedFileUrls_uploadDataImages = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();
  }
}
