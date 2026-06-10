import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blurhash/flutter_blurhash.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:octo_image/octo_image.dart';
import 'package:provider/provider.dart';
import 'item_store_in_categorie_list_model.dart';
export 'item_store_in_categorie_list_model.dart';

class ItemStoreInCategorieListWidget extends StatefulWidget {
  const ItemStoreInCategorieListWidget({
    super.key,
    required this.documentStore,
    required this.isVertical,
  });

  final StoresRecord? documentStore;
  final bool? isVertical;

  @override
  State<ItemStoreInCategorieListWidget> createState() =>
      _ItemStoreInCategorieListWidgetState();
}

class _ItemStoreInCategorieListWidgetState
    extends State<ItemStoreInCategorieListWidget> {
  late ItemStoreInCategorieListModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ItemStoreInCategorieListModel());

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 30.0,
            height: 30.0,
            child: SpinKitChasingDots(
              color: FlutterFlowTheme.of(context).secondary,
              size: 30.0,
            ),
          ),
        ),
      );
    }

    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        if (valueOrDefault<double>(
              functions.distanceBeetwenPoint(
                  FFAppState().myLocation.latLng == null
                      ? currentUserLocationValue
                      : FFAppState().myLocation.latLng,
                  widget!.documentStore?.address?.latLng),
              0.0,
            ) >=
            FFAppConstants.radiusKMpopup) {
          var confirmDialogResponse = await showDialog<bool>(
                context: context,
                builder: (alertDialogContext) {
                  return AlertDialog(
                    title: Text(
                        'Este comercio esta a más de ${valueOrDefault<String>(
                      FFAppConstants.radiusKMpopup.toString(),
                      '0',
                    )} KM de tu ubicación.'),
                    content: Text('¿Quieres continuar?'),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(alertDialogContext, false),
                        child: Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(alertDialogContext, true),
                        child: Text('Continuar'),
                      ),
                    ],
                  );
                },
              ) ??
              false;
          if (!confirmDialogResponse) {
            return;
          }
        }

        context.pushNamed(
          ProfileStoreWidget.routeName,
          queryParameters: {
            'documentStore': serializeParam(
              widget!.documentStore,
              ParamType.Document,
            ),
          }.withoutNulls,
          extra: <String, dynamic>{
            'documentStore': widget!.documentStore,
          },
        );
      },
      child: Container(
        width: !widget!.isVertical!
            ? 200.0
            : (MediaQuery.sizeOf(context).width < kBreakpointSmall
                ? ((MediaQuery.sizeOf(context).width - 32.0 - 12.0) * 0.5)
                : 200.0),
        height: 220.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.infinity,
              height: 120.0,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.0),
                      topRight: Radius.circular(8.0),
                    ),
                    child: OctoImage(
                      placeholderBuilder: (_) => SizedBox.expand(
                        child: Image(
                          image: BlurHashImage(
                              widget!.documentStore!.coverBlurHash),
                          fit: BoxFit.cover,
                        ),
                      ),
                      image: NetworkImage(
                        widget!.documentStore!.coverProfile,
                      ),
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(6.0, 6.0, 0.0, 0.0),
                    child: Container(
                      width: 50.0,
                      height: 50.0,
                      decoration: BoxDecoration(
                        color: Color(0x19FFFFFF),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 2.0,
                            sigmaY: 2.0,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(4.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: OctoImage(
                                placeholderBuilder: (_) => SizedBox.expand(
                                  child: Image(
                                    image: BlurHashImage(
                                        widget!.documentStore!.logoBlurHash),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                image: NetworkImage(
                                  widget!.documentStore!.logo,
                                ),
                                width: 50.0,
                                height: 50.0,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      widget!.documentStore!.name,
                      maxLines: 2,
                      minFontSize: 10.0,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Text(
                      !(widget!.documentStore!.categories.isNotEmpty)
                          ? widget!.documentStore!.description
                          : functions.convertArrayInString(widget!
                              .documentStore!.categories
                              .map((e) => e.label)
                              .toList()),
                      maxLines: 3,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 10.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Spacer(),
                    if (!widget!.documentStore!.configurationStore.isOnline)
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.place_rounded,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 15.0,
                          ),
                          Expanded(
                            child: Text(
                              '${valueOrDefault<String>(
                                functions
                                    .roundDoubleTwoDecimal(
                                        valueOrDefault<double>(
                                      functions.distanceBeetwenPoint(
                                          widget!
                                              .documentStore?.address?.latLng,
                                          FFAppState().myLocation.latLng == null
                                              ? currentUserLocationValue
                                              : FFAppState().myLocation.latLng),
                                      0.0,
                                    ))
                                    .toString(),
                                '0',
                              )} km aprox.',
                              maxLines: 1,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ].divide(SizedBox(width: 4.0)),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
