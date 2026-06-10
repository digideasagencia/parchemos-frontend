import '/admin/confirm_purshase/confirm_purshase_widget.dart';
import '/admin/item_product_car/item_product_car_widget.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/loading_text_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'my_car_widget.dart' show MyCarWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyCarModel extends FlutterFlowModel<MyCarWidget> {
  ///  Local state fields for this page.

  double totalCar = 0.0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getTotalCar)] action in MyCar widget.
  ApiCallResponse? apiResultTotalCarPageOnLoad;
  // Stores action output result for [Backend Call - API (getTotalCar)] action in Column widget.
  ApiCallResponse? apiResultTotalCarRefresh;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
