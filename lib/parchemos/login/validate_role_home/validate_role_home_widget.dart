import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'validate_role_home_model.dart';
export 'validate_role_home_model.dart';

class ValidateRoleHomeWidget extends StatefulWidget {
  const ValidateRoleHomeWidget({super.key});

  static String routeName = 'ValidateRoleHome';
  static String routePath = 'validateRoleHome';

  @override
  State<ValidateRoleHomeWidget> createState() => _ValidateRoleHomeWidgetState();
}

class _ValidateRoleHomeWidgetState extends State<ValidateRoleHomeWidget> {
  late ValidateRoleHomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ValidateRoleHomeModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'ValidateRoleHome'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      ),
    );
  }
}
