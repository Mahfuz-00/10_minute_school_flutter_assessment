import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/debug/debug_flags.dart';
import '../models/notice_model.dart';
import 'notices_local_data_source.dart';

/// A Dio `HttpClientAdapter` that answers the three endpoints from the brief
/// out of an in-memory copy of `assets/mock/notices.json`.
///
/// Read flags are hydrated from local storage on first use and kept in memory
/// afterwards, so a successful `POST` is reflected by the next `GET`.
class MockNoticesApi implements HttpClientAdapter {
  MockNoticesApi({
    required this.loadDelay,
    required this.saveDelay,
    required this.control,
    required NoticesLocalDataSource local,
    AssetBundle? bundle,
  }) : _local = local,
       _bundle = bundle ?? rootBundle;

  final Duration loadDelay;
  final Duration saveDelay;
  final MockApiControl control;
  final NoticesLocalDataSource _local;
  final AssetBundle _bundle;

  List<NoticeModel>? _notices;
  Future<void>? _loading;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await _ensureLoaded();

    final path = options.uri.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == AppConfig.noticesPath) {
      return _handleList(options);
    }
    if (method == 'POST' && path == '${AppConfig.noticesPath}/read-all') {
      return _handleReadAll(options);
    }

    final readStateMatch = RegExp(
      '^${RegExp.escape(AppConfig.noticesPath)}/([^/]+)/(read|unread)\$',
    ).firstMatch(path);
    if (method == 'POST' && readStateMatch != null) {
      return _handleSetReadState(
        options,
        id: readStateMatch.group(1)!,
        isRead: readStateMatch.group(2) == 'read',
      );
    }

    return _json(options, const {'error': 'not_found'}, statusCode: 404);
  }

  @override
  void close({bool force = false}) {}

  /// Drops the in-memory copy so the next request re-seeds from the JSON asset
  /// and whatever read flags are left in local storage.
  Future<void> resetReadFlags() async {
    _loading = null;
    _notices = null;
    await _ensureLoaded();
  }

  Future<ResponseBody> _handleList(RequestOptions options) async {
    if (control.failLoad) {
      // Sticky on purpose: the switch stays on and every load keeps failing
      // until it is turned off, which is what makes the error state easy to
      // inspect (turning it off reloads and recovers).
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: 'Simulated load failure',
      );
    }

    await Future<void>.delayed(loadDelay);

    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final source = _notices ?? const <NoticeModel>[];
    final visible = control.returnEmpty
        ? <NoticeModel>[]
        : source
              .where((notice) => !unreadOnly || !notice.isRead)
              .toList(growable: false);

    return _json(options, {
      'server_time': DateTime.now().toIso8601String(),
      'notices': visible.map((notice) => notice.toMap()).toList(),
    });
  }

  Future<ResponseBody> _handleSetReadState(
    RequestOptions options, {
    required String id,
    required bool isRead,
  }) async {
    if (control.failNextSave) {
      control.consumeSaveFailure();
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: 'Simulated save failure',
      );
    }

    await Future<void>.delayed(saveDelay);

    final notices = _notices;
    final index = notices?.indexWhere((notice) => notice.id == id) ?? -1;
    if (notices == null || index < 0) {
      return _json(options, const {'error': 'not_found'}, statusCode: 404);
    }

    notices[index] = notices[index].copyWith(isRead: isRead);
    return _json(options, {'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleReadAll(RequestOptions options) async {
    if (control.failNextSave) {
      control.consumeSaveFailure();
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        error: 'Simulated save failure',
      );
    }

    await Future<void>.delayed(saveDelay);

    final notices = _notices ?? const <NoticeModel>[];
    final updated = notices.where((notice) => !notice.isRead).length;
    _notices = notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList(growable: true);

    return _json(options, {'updated': updated});
  }

  Future<void> _ensureLoaded() => _loading ??= _load();

  Future<void> _load() async {
    final raw = await _bundle.loadString(AppConfig.mockNoticesAsset);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final notices = (decoded['notices'] as List<dynamic>)
        .map((item) => NoticeModel.fromMap(item as Map<String, dynamic>))
        .toList();

    final savedFlags = await _local.readFlags();
    _notices = notices
        .map(
          (notice) => savedFlags.containsKey(notice.id)
              ? notice.copyWith(isRead: savedFlags[notice.id] ?? notice.isRead)
              : notice,
        )
        .toList();
  }

  ResponseBody _json(
    RequestOptions options,
    Map<String, dynamic> body, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }
}
