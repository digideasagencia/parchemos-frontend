import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/item_store_in_categorie_list_widget.dart';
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
import 'search_store_model.dart';
export 'search_store_model.dart';

class SearchStoreWidget extends StatefulWidget {
  const SearchStoreWidget({
    super.key,
    required this.termSearch,
  });

  final String? termSearch;

  static String routeName = 'SearchStore';
  static String routePath = 'searchStore';

  @override
  State<SearchStoreWidget> createState() => _SearchStoreWidgetState();
}

class _SearchStoreWidgetState extends State<SearchStoreWidget> {
  late SearchStoreModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchStoreModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'SearchStore'});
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
                          hint: '¿Qué estás buscando?',
                          termSearch: widget!.termSearch,
                          collectionSearch: CollectionsSearch.Stores,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 0.0),
                  child: StreamBuilder<List<StoresRecord>>(
                    stream: FFAppState().allStores(
                      requestFn: () => queryStoresRecord(
                        queryBuilder: (storesRecord) => storesRecord
                            .where(
                              'status',
                              isEqualTo: StatusStore.Active.name,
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
                      List<StoresRecord> containerCategoriesStoresRecordList =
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
                                  final listResult = containerCategoriesStoresRecordList
                                      .where((e) => functions.searchInList(
                                          _model
                                              .searchModel
                                              .textFieldSearchTextController
                                              .text,
                                          '${e.name} ${functions.convertArrayInString(e.categories.map((e) => e.label).toList())} ${e.description}')!)
                                      .toList()
                                      .sortedList(
                                          keyOf: (e) =>
                                              functions.distanceBeetwenPoint(
                                                  e.address.latLng,
                                                  FFAppState()
                                                              .myLocation
                                                              .latLng ==
                                                          null
                                                      ? currentUserLocationValue
                                                      : FFAppState()
                                                          .myLocation
                                                          .latLng)!,
                                          desc: false)
                                      .toList();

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
                                      return ItemStoreInCategorieListWidget(
                                        key: Key(
                                            'Keye17_${listResultIndex}_of_${listResult.length}'),
                                        isVertical: true,
                                        documentStore: listResultItem,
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
