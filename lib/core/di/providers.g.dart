// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(secureStorage)
const secureStorageProvider = SecureStorageProvider._();

final class SecureStorageProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorage,
          FlutterSecureStorage,
          FlutterSecureStorage
        >
    with $Provider<FlutterSecureStorage> {
  const SecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorage create(Ref ref) {
    return secureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorage>(value),
    );
  }
}

String _$secureStorageHash() => r'0cd1b80f91784467390034386f925a0be155bfbd';

@ProviderFor(networkInfo)
const networkInfoProvider = NetworkInfoProvider._();

final class NetworkInfoProvider
    extends $FunctionalProvider<NetworkInfo, NetworkInfo, NetworkInfo>
    with $Provider<NetworkInfo> {
  const NetworkInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkInfoHash();

  @$internal
  @override
  $ProviderElement<NetworkInfo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkInfo create(Ref ref) {
    return networkInfo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkInfo>(value),
    );
  }
}

String _$networkInfoHash() => r'827baff13b8d903624b678046acf8602464fda8b';

@ProviderFor(noticesLocalDataSource)
const noticesLocalDataSourceProvider = NoticesLocalDataSourceProvider._();

final class NoticesLocalDataSourceProvider
    extends
        $FunctionalProvider<
          NoticesLocalDataSource,
          NoticesLocalDataSource,
          NoticesLocalDataSource
        >
    with $Provider<NoticesLocalDataSource> {
  const NoticesLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesLocalDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticesLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesLocalDataSource create(Ref ref) {
    return noticesLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesLocalDataSource>(value),
    );
  }
}

String _$noticesLocalDataSourceHash() =>
    r'61208393fbfa3dcd2804ea079e1531081320ce3a';

/// The whole "server" for this assessment: a Dio adapter backed by local JSON.

@ProviderFor(mockNoticesApi)
const mockNoticesApiProvider = MockNoticesApiProvider._();

/// The whole "server" for this assessment: a Dio adapter backed by local JSON.

final class MockNoticesApiProvider
    extends $FunctionalProvider<MockNoticesApi, MockNoticesApi, MockNoticesApi>
    with $Provider<MockNoticesApi> {
  /// The whole "server" for this assessment: a Dio adapter backed by local JSON.
  const MockNoticesApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticesApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticesApiHash();

  @$internal
  @override
  $ProviderElement<MockNoticesApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockNoticesApi create(Ref ref) {
    return mockNoticesApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticesApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticesApi>(value),
    );
  }
}

String _$mockNoticesApiHash() => r'17fb89c8ebbb6b8977690408f2fe9a50f9c7251e';

@ProviderFor(dio)
const dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'10444f2655434788e72e2225bb09e78dffea9ecc';

@ProviderFor(noticesRemoteDataSource)
const noticesRemoteDataSourceProvider = NoticesRemoteDataSourceProvider._();

final class NoticesRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          NoticesRemoteDataSource,
          NoticesRemoteDataSource,
          NoticesRemoteDataSource
        >
    with $Provider<NoticesRemoteDataSource> {
  const NoticesRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticesRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRemoteDataSource create(Ref ref) {
    return noticesRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRemoteDataSource>(value),
    );
  }
}

String _$noticesRemoteDataSourceHash() =>
    r'3c7102ce265d29fb53e10ba92b8d847eebacdfa5';

@ProviderFor(noticesRepository)
const noticesRepositoryProvider = NoticesRepositoryProvider._();

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  const NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'e3202555330dfeb842e2afa242a43af0068216e5';

@ProviderFor(getNotices)
const getNoticesProvider = GetNoticesProvider._();

final class GetNoticesProvider
    extends $FunctionalProvider<GetNotices, GetNotices, GetNotices>
    with $Provider<GetNotices> {
  const GetNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesHash();

  @$internal
  @override
  $ProviderElement<GetNotices> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNotices create(Ref ref) {
    return getNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotices value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotices>(value),
    );
  }
}

String _$getNoticesHash() => r'25b86e774c090ea306a63ecf875f45b05cc29c5f';

@ProviderFor(setNoticeReadState)
const setNoticeReadStateProvider = SetNoticeReadStateProvider._();

final class SetNoticeReadStateProvider
    extends
        $FunctionalProvider<
          SetNoticeReadState,
          SetNoticeReadState,
          SetNoticeReadState
        >
    with $Provider<SetNoticeReadState> {
  const SetNoticeReadStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'setNoticeReadStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$setNoticeReadStateHash();

  @$internal
  @override
  $ProviderElement<SetNoticeReadState> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SetNoticeReadState create(Ref ref) {
    return setNoticeReadState(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SetNoticeReadState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SetNoticeReadState>(value),
    );
  }
}

String _$setNoticeReadStateHash() =>
    r'3e626ca4493a3da7fb2baab12ba3d2321878a8fb';

@ProviderFor(markAllNoticesRead)
const markAllNoticesReadProvider = MarkAllNoticesReadProvider._();

final class MarkAllNoticesReadProvider
    extends
        $FunctionalProvider<
          MarkAllNoticesRead,
          MarkAllNoticesRead,
          MarkAllNoticesRead
        >
    with $Provider<MarkAllNoticesRead> {
  const MarkAllNoticesReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllNoticesReadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllNoticesReadHash();

  @$internal
  @override
  $ProviderElement<MarkAllNoticesRead> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllNoticesRead create(Ref ref) {
    return markAllNoticesRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllNoticesRead value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllNoticesRead>(value),
    );
  }
}

String _$markAllNoticesReadHash() =>
    r'df16880211e3346b3bbe4f6b0b58f42540e08e20';
