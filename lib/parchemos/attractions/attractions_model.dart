import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/item_attraction_in_categorie_list_widget.dart';
import '/components/list_empty_widget.dart';
import '/components/loading_banner_widget.dart';
import '/components/loading_categories_single_widget.dart';
import '/components/search_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'attractions_widget.dart' show AttractionsWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AttractionsModel extends FlutterFlowModel<AttractionsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Search component.
  late SearchModel searchModel;
  List<CategoriesRecord>? categoriasPreviousSnapshot;
  List<EventsRecord>? containerAttractionsPreviousSnapshot;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();

  @override
  void initState(BuildContext context) {
    searchModel = createModel(context, () => SearchModel());
  }

  @override
  void dispose() {
    searchModel.dispose();
  }
}
