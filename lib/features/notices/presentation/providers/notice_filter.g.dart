// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilter)
const noticeFilterProvider = NoticeFilterProvider._();

final class NoticeFilterProvider
    extends $NotifierProvider<NoticeFilter, NoticeFilterState> {
  const NoticeFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterHash();

  @$internal
  @override
  NoticeFilter create() => NoticeFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilterState>(value),
    );
  }
}

String _$noticeFilterHash() => r'9cf70d0228ded610a5ee56a6d3d6cb4fa7a27b51';

abstract class _$NoticeFilter extends $Notifier<NoticeFilterState> {
  NoticeFilterState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<NoticeFilterState, NoticeFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilterState, NoticeFilterState>,
              NoticeFilterState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
