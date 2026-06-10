import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/item_attraction_in_categorie_list_widget.dart';
import '/components/list_empty_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'attractions_for_categorie_model.dart';
export 'attractions_for_categorie_model.dart';

class AttractionsForCategorieWidget extends StatefulWidget {
  const AttractionsForCategorieWidget({
    super.key,
    required this.documentCategorie,
  });

  final CategoriesRecord? documentCategorie;

  static String routeName = 'AttractionsForCategorie';
  static String routePath = 'attractionForCategorie';

  @override
  State<AttractionsForCategorieWidget> createState() =>
      _AttractionsForCategorieWidgetState();
}

class _AttractionsForCategorieWidgetState
    extends State<AttractionsForCategorieWidget> {
  late AttractionsForCategorieModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AttractionsForCategorieModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'AttractionsForCategorie'});
    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    FlutterFlowIconButton(
                      borderColor: FlutterFlowTheme.of(context).primary,
                      borderRadius: 15.0,
                      borderWidth: 2.0,
                      buttonSize: 50.0,
                      icon: Icon(
                        Icons.keyboard_arrow_left_rounded,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 25.0,
                      ),
                      onPressed: () async {
                        context.safePop();
                      },
                    ),
                    Expanded(
                      child: Text(
                        widget!.documentCategorie!.name,
                        style:
                            FlutterFlowTheme.of(context).headlineLarge.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-1.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            _model.selectedSubcategories = [];
                            safeSetState(() {});
                          },
                          child: Container(
                            width: 80.0,
                            height: 80.0,
                            decoration: BoxDecoration(
                              color: _model.selectedSubcategories.length == 0
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                              borderRadius: BorderRadius.circular(9.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.asset(
                                        'assets/images/Recurso_7.png',
                                        width: 32.0,
                                        height: 32.0,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      'Todos',
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            ),
                          ),
                        ),
                        StreamBuilder<List<SubcategoriesRecord>>(
                          stream: querySubcategoriesRecord(
                            parent: widget!.documentCategorie?.reference,
                            queryBuilder: (subcategoriesRecord) =>
                                subcategoriesRecord.orderBy('name'),
                          ),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 30.0,
                                  height: 30.0,
                                  child: SpinKitChasingDots(
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    size: 30.0,
                                  ),
                                ),
                              );
                            }
                            List<SubcategoriesRecord>
                                rowSubcategoriesRecordList = snapshot.data!;

                            return Row(
                              mainAxisSize: MainAxisSize.max,
                              children: List.generate(
                                  rowSubcategoriesRecordList.length,
                                  (rowIndex) {
                                final rowSubcategoriesRecord =
                                    rowSubcategoriesRecordList[rowIndex];
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    if (_model.selectedSubcategories.contains(
                                        rowSubcategoriesRecord.reference)) {
                                      _model.removeFromSelectedSubcategories(
                                          rowSubcategoriesRecord.reference);
                                      safeSetState(() {});
                                      return;
                                    } else {
                                      _model.addToSelectedSubcategories(
                                          rowSubcategoriesRecord.reference);
                                      safeSetState(() {});
                                      return;
                                    }
                                  },
                                  child: Container(
                                    width: 80.0,
                                    height: 80.0,
                                    decoration: BoxDecoration(
                                      color: (_model.selectedSubcategories
                                                      .length >
                                                  0) &&
                                              _model.selectedSubcategories
                                                  .contains(
                                                      rowSubcategoriesRecord
                                                          .reference)
                                          ? FlutterFlowTheme.of(context).primary
                                          : FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              child: CachedNetworkImage(
                                                fadeInDuration:
                                                    Duration(milliseconds: 50),
                                                fadeOutDuration:
                                                    Duration(milliseconds: 50),
                                                imageUrl: rowSubcategoriesRecord
                                                    .image,
                                                width: 32.0,
                                                height: 32.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Flexible(
                                            child: Text(
                                              rowSubcategoriesRecord.name,
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ),
                                        ].divide(SizedBox(height: 4.0)),
                                      ),
                                    ),
                                  ),
                                );
                              }).divide(SizedBox(width: 8.0)),
                            );
                          },
                        ),
                      ]
                          .divide(SizedBox(width: 8.0))
                          .addToStart(SizedBox(width: 16.0))
                          .addToEnd(SizedBox(width: 16.0)),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: StreamBuilder<List<EventsRecord>>(
                    stream: FFAppState().attractionForCategorie(
                      uniqueQueryKey: widget!.documentCategorie?.reference.id,
                      requestFn: () => queryEventsRecord(
                        queryBuilder: (eventsRecord) => eventsRecord
                            .where(
                              'status',
                              isEqualTo: StatusStore.Active.name,
                            )
                            .where(
                              'statusDelete',
                              isEqualTo: false,
                            )
                            .where(
                              'categorie',
                              isEqualTo: widget!.documentCategorie?.reference,
                            ),
                      ),
                    )..listen((snapshot) {
                        List<EventsRecord> containerCategoriesEventsRecordList =
                            snapshot;
                        if (_model.containerCategoriesPreviousSnapshot !=
                                null &&
                            !const ListEquality(EventsRecordDocumentEquality())
                                .equals(
                                    containerCategoriesEventsRecordList,
                                    _model
                                        .containerCategoriesPreviousSnapshot)) {
                          () async {
                            FFAppState().clearAttractionForCategorieCacheKey(
                                widget!.documentCategorie?.reference.id);

                            safeSetState(() {});
                          }();
                        }
                        _model.containerCategoriesPreviousSnapshot = snapshot;
                      }),
                    builder: (context, snapshot) {
                      // Customize what your widget looks like when it's loading.
                      if (!snapshot.hasData) {
                        return Center(
                          child: SizedBox(
                            width: 30.0,
                            height: 30.0,
                            child: SpinKitChasingDots(
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 30.0,
                            ),
                          ),
                        );
                      }
                      List<EventsRecord> containerCategoriesEventsRecordList =
                          snapshot.data!;

                      return Container(
                        decoration: BoxDecoration(),
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Builder(
                                builder: (context) {
                                  final listResult = functions
                                      .filterAttractionsForSubcategorie(
                                          _model.selectedSubcategories.toList(),
                                          containerCategoriesEventsRecordList
                                              .toList())
                                      .sortedList(
                                          keyOf: (e) =>
                                              functions.distanceBeetwenPoint(
                                                  e.dataPlaceEvent.address
                                                      .latLng,
                                                  currentUserLocationValue)!,
                                          desc: false)
                                      .toList();
                                  if (listResult.isEmpty) {
                                    return Center(
                                      child: Container(
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.8,
                                        child: ListEmptyWidget(
                                          text: _model.selectedSubcategories
                                                      .length ==
                                                  0
                                              ? 'No hay comercios registrados en esta categoría'
                                              : 'No se han encontrado comercios para las subcategorías seleccionadas',
                                          height: 14,
                                        ),
                                      ),
                                    );
                                  }

                                  return Wrap(
                                    spacing: 12.0,
                                    runSpacing: 12.0,
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.horizontal,
                                    runAlignment: WrapAlignment.start,
                                    verticalDirection: VerticalDirection.down,
                                    clipBehavior: Clip.none,
                                    children: List.generate(listResult.length,
                                        (listResultIndex) {
                                      final listResultItem =
                                          listResult[listResultIndex];
                                      return ItemAttractionInCategorieListWidget(
                                        key: Key(
                                            'Keyaie_${listResultIndex}_of_${listResult.length}'),
                                        isVertical: true,
                                        documentAttractions: listResultItem,
                                      );
                                    }),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
