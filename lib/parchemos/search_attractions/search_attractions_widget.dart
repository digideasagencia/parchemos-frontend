import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/item_attraction_in_categorie_list_widget.dart';
import '/components/list_empty_widget.dart';
import '/components/search_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'search_attractions_model.dart';
export 'search_attractions_model.dart';

class SearchAttractionsWidget extends StatefulWidget {
  const SearchAttractionsWidget({
    super.key,
    required this.termSearch,
  });

  final String? termSearch;

  static String routeName = 'SearchAttractions';
  static String routePath = 'searchAttractions';

  @override
  State<SearchAttractionsWidget> createState() =>
      _SearchAttractionsWidgetState();
}

class _SearchAttractionsWidgetState extends State<SearchAttractionsWidget> {
  late SearchAttractionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchAttractionsModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'SearchAttractions'});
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
                      child: wrapWithModel(
                        model: _model.searchModel,
                        updateCallback: () => safeSetState(() {}),
                        updateOnChange: true,
                        child: SearchWidget(
                          hint: '¿Qué quieres hacer hoy?',
                          termSearch: widget!.termSearch,
                          collectionSearch: CollectionsSearch.Events,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 0.0),
                  child: StreamBuilder<List<EventsRecord>>(
                    stream: FFAppState().allEvents(
                      requestFn: () => queryEventsRecord(
                        queryBuilder: (eventsRecord) => eventsRecord
                            .where(
                              'status',
                              isEqualTo: StatusEvents.Active.name,
                            )
                            .where(
                              'statusDelete',
                              isEqualTo: false,
                            ),
                      ),
                    ),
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
                                  final listResult =
                                      containerCategoriesEventsRecordList
                                          .where((e) => functions.searchInList(
                                              _model
                                                  .searchModel
                                                  .textFieldSearchTextController
                                                  .text,
                                              '${e.name} ${e.description}')!)
                                          .toList()
                                          .sortedList(
                                              keyOf: (e) => functions
                                                  .distanceBeetwenPoint(
                                                      e.dataPlaceEvent.address
                                                          .latLng,
                                                      currentUserLocationValue)!,
                                              desc: false)
                                          .toList();
                                  if (listResult.isEmpty) {
                                    return Center(
                                      child: Container(
                                        height: 500.0,
                                        child: ListEmptyWidget(
                                          text:
                                              'No hay resultados que coincidan',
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
                                            'Keys1f_${listResultIndex}_of_${listResult.length}'),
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
