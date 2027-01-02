import 'dart:async';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:selfprivacy/utils/scalars.dart';
import 'schema.graphql.dart';
import 'server_api.graphql.dart';

class Fragment$importSourceFields {
  Fragment$importSourceFields({
    required this.locationName,
    this.lastAutomaticBackup,
    this.backupInterval,
    required this.isInUse,
    required this.snapshots,
    this.$__typename = 'ImportSourceInfo',
  });

  factory Fragment$importSourceFields.fromJson(Map<String, dynamic> json) {
    final l$locationName = json['locationName'];
    final l$lastAutomaticBackup = json['lastAutomaticBackup'];
    final l$backupInterval = json['backupInterval'];
    final l$isInUse = json['isInUse'];
    final l$snapshots = json['snapshots'];
    final l$$__typename = json['__typename'];
    return Fragment$importSourceFields(
      locationName: (l$locationName as String),
      lastAutomaticBackup: l$lastAutomaticBackup == null
          ? null
          : dateTimeFromJson(l$lastAutomaticBackup),
      backupInterval: (l$backupInterval as int?),
      isInUse: (l$isInUse as bool),
      snapshots: (l$snapshots as List<dynamic>)
          .map(
            (e) => Fragment$importSourceFields$snapshots.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String locationName;

  final DateTime? lastAutomaticBackup;

  final int? backupInterval;

  final bool isInUse;

  final List<Fragment$importSourceFields$snapshots> snapshots;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$locationName = locationName;
    _resultData['locationName'] = l$locationName;
    final l$lastAutomaticBackup = lastAutomaticBackup;
    _resultData['lastAutomaticBackup'] = l$lastAutomaticBackup == null
        ? null
        : dateTimeToJson(l$lastAutomaticBackup);
    final l$backupInterval = backupInterval;
    _resultData['backupInterval'] = l$backupInterval;
    final l$isInUse = isInUse;
    _resultData['isInUse'] = l$isInUse;
    final l$snapshots = snapshots;
    _resultData['snapshots'] = l$snapshots.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$locationName = locationName;
    final l$lastAutomaticBackup = lastAutomaticBackup;
    final l$backupInterval = backupInterval;
    final l$isInUse = isInUse;
    final l$snapshots = snapshots;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$locationName,
      l$lastAutomaticBackup,
      l$backupInterval,
      l$isInUse,
      Object.hashAll(l$snapshots.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$importSourceFields ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$locationName = locationName;
    final lOther$locationName = other.locationName;
    if (l$locationName != lOther$locationName) {
      return false;
    }
    final l$lastAutomaticBackup = lastAutomaticBackup;
    final lOther$lastAutomaticBackup = other.lastAutomaticBackup;
    if (l$lastAutomaticBackup != lOther$lastAutomaticBackup) {
      return false;
    }
    final l$backupInterval = backupInterval;
    final lOther$backupInterval = other.backupInterval;
    if (l$backupInterval != lOther$backupInterval) {
      return false;
    }
    final l$isInUse = isInUse;
    final lOther$isInUse = other.isInUse;
    if (l$isInUse != lOther$isInUse) {
      return false;
    }
    final l$snapshots = snapshots;
    final lOther$snapshots = other.snapshots;
    if (l$snapshots.length != lOther$snapshots.length) {
      return false;
    }
    for (int i = 0; i < l$snapshots.length; i++) {
      final l$snapshots$entry = l$snapshots[i];
      final lOther$snapshots$entry = lOther$snapshots[i];
      if (l$snapshots$entry != lOther$snapshots$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$importSourceFields
    on Fragment$importSourceFields {
  CopyWith$Fragment$importSourceFields<Fragment$importSourceFields>
  get copyWith => CopyWith$Fragment$importSourceFields(this, (i) => i);
}

abstract class CopyWith$Fragment$importSourceFields<TRes> {
  factory CopyWith$Fragment$importSourceFields(
    Fragment$importSourceFields instance,
    TRes Function(Fragment$importSourceFields) then,
  ) = _CopyWithImpl$Fragment$importSourceFields;

  factory CopyWith$Fragment$importSourceFields.stub(TRes res) =
      _CopyWithStubImpl$Fragment$importSourceFields;

  TRes call({
    String? locationName,
    DateTime? lastAutomaticBackup,
    int? backupInterval,
    bool? isInUse,
    List<Fragment$importSourceFields$snapshots>? snapshots,
    String? $__typename,
  });
  TRes snapshots(
    Iterable<Fragment$importSourceFields$snapshots> Function(
      Iterable<
        CopyWith$Fragment$importSourceFields$snapshots<
          Fragment$importSourceFields$snapshots
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Fragment$importSourceFields<TRes>
    implements CopyWith$Fragment$importSourceFields<TRes> {
  _CopyWithImpl$Fragment$importSourceFields(this._instance, this._then);

  final Fragment$importSourceFields _instance;

  final TRes Function(Fragment$importSourceFields) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? locationName = _undefined,
    Object? lastAutomaticBackup = _undefined,
    Object? backupInterval = _undefined,
    Object? isInUse = _undefined,
    Object? snapshots = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$importSourceFields(
      locationName: locationName == _undefined || locationName == null
          ? _instance.locationName
          : (locationName as String),
      lastAutomaticBackup: lastAutomaticBackup == _undefined
          ? _instance.lastAutomaticBackup
          : (lastAutomaticBackup as DateTime?),
      backupInterval: backupInterval == _undefined
          ? _instance.backupInterval
          : (backupInterval as int?),
      isInUse: isInUse == _undefined || isInUse == null
          ? _instance.isInUse
          : (isInUse as bool),
      snapshots: snapshots == _undefined || snapshots == null
          ? _instance.snapshots
          : (snapshots as List<Fragment$importSourceFields$snapshots>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes snapshots(
    Iterable<Fragment$importSourceFields$snapshots> Function(
      Iterable<
        CopyWith$Fragment$importSourceFields$snapshots<
          Fragment$importSourceFields$snapshots
        >
      >,
    )
    _fn,
  ) => call(
    snapshots: _fn(
      _instance.snapshots.map(
        (e) => CopyWith$Fragment$importSourceFields$snapshots(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Fragment$importSourceFields<TRes>
    implements CopyWith$Fragment$importSourceFields<TRes> {
  _CopyWithStubImpl$Fragment$importSourceFields(this._res);

  TRes _res;

  call({
    String? locationName,
    DateTime? lastAutomaticBackup,
    int? backupInterval,
    bool? isInUse,
    List<Fragment$importSourceFields$snapshots>? snapshots,
    String? $__typename,
  }) => _res;

  snapshots(_fn) => _res;
}

const fragmentDefinitionimportSourceFields = FragmentDefinitionNode(
  name: NameNode(value: 'importSourceFields'),
  typeCondition: TypeConditionNode(
    on: NamedTypeNode(
      name: NameNode(value: 'ImportSourceInfo'),
      isNonNull: false,
    ),
  ),
  directives: [],
  selectionSet: SelectionSetNode(
    selections: [
      FieldNode(
        name: NameNode(value: 'locationName'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'lastAutomaticBackup'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'backupInterval'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'isInUse'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
      FieldNode(
        name: NameNode(value: 'snapshots'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(
          selections: [
            FieldNode(
              name: NameNode(value: 'id'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'serviceId'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'serviceName'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'isKnownService'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'createdAt'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'reason'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: 'size'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
            FieldNode(
              name: NameNode(value: '__typename'),
              alias: null,
              arguments: [],
              directives: [],
              selectionSet: null,
            ),
          ],
        ),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ],
  ),
);
const documentNodeFragmentimportSourceFields = DocumentNode(
  definitions: [fragmentDefinitionimportSourceFields],
);

extension ClientExtension$Fragment$importSourceFields on graphql.GraphQLClient {
  void writeFragment$importSourceFields({
    required Fragment$importSourceFields data,
    required Map<String, dynamic> idFields,
    bool broadcast = true,
  }) => this.writeFragment(
    graphql.FragmentRequest(
      idFields: idFields,
      fragment: const graphql.Fragment(
        fragmentName: 'importSourceFields',
        document: documentNodeFragmentimportSourceFields,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Fragment$importSourceFields? readFragment$importSourceFields({
    required Map<String, dynamic> idFields,
    bool optimistic = true,
  }) {
    final result = this.readFragment(
      graphql.FragmentRequest(
        idFields: idFields,
        fragment: const graphql.Fragment(
          fragmentName: 'importSourceFields',
          document: documentNodeFragmentimportSourceFields,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Fragment$importSourceFields.fromJson(result);
  }
}

class Fragment$importSourceFields$snapshots {
  Fragment$importSourceFields$snapshots({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.isKnownService,
    required this.createdAt,
    required this.reason,
    this.size,
    this.$__typename = 'ImportSnapshotInfo',
  });

  factory Fragment$importSourceFields$snapshots.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$serviceId = json['serviceId'];
    final l$serviceName = json['serviceName'];
    final l$isKnownService = json['isKnownService'];
    final l$createdAt = json['createdAt'];
    final l$reason = json['reason'];
    final l$size = json['size'];
    final l$$__typename = json['__typename'];
    return Fragment$importSourceFields$snapshots(
      id: (l$id as String),
      serviceId: (l$serviceId as String),
      serviceName: (l$serviceName as String),
      isKnownService: (l$isKnownService as bool),
      createdAt: dateTimeFromJson(l$createdAt),
      reason: fromJson$Enum$BackupReason((l$reason as String)),
      size: (l$size as num?)?.toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String serviceId;

  final String serviceName;

  final bool isKnownService;

  final DateTime createdAt;

  final Enum$BackupReason reason;

  final double? size;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$serviceId = serviceId;
    _resultData['serviceId'] = l$serviceId;
    final l$serviceName = serviceName;
    _resultData['serviceName'] = l$serviceName;
    final l$isKnownService = isKnownService;
    _resultData['isKnownService'] = l$isKnownService;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = dateTimeToJson(l$createdAt);
    final l$reason = reason;
    _resultData['reason'] = toJson$Enum$BackupReason(l$reason);
    final l$size = size;
    _resultData['size'] = l$size;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$serviceId = serviceId;
    final l$serviceName = serviceName;
    final l$isKnownService = isKnownService;
    final l$createdAt = createdAt;
    final l$reason = reason;
    final l$size = size;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$serviceId,
      l$serviceName,
      l$isKnownService,
      l$createdAt,
      l$reason,
      l$size,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Fragment$importSourceFields$snapshots ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$serviceId = serviceId;
    final lOther$serviceId = other.serviceId;
    if (l$serviceId != lOther$serviceId) {
      return false;
    }
    final l$serviceName = serviceName;
    final lOther$serviceName = other.serviceName;
    if (l$serviceName != lOther$serviceName) {
      return false;
    }
    final l$isKnownService = isKnownService;
    final lOther$isKnownService = other.isKnownService;
    if (l$isKnownService != lOther$isKnownService) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$reason = reason;
    final lOther$reason = other.reason;
    if (l$reason != lOther$reason) {
      return false;
    }
    final l$size = size;
    final lOther$size = other.size;
    if (l$size != lOther$size) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Fragment$importSourceFields$snapshots
    on Fragment$importSourceFields$snapshots {
  CopyWith$Fragment$importSourceFields$snapshots<
    Fragment$importSourceFields$snapshots
  >
  get copyWith =>
      CopyWith$Fragment$importSourceFields$snapshots(this, (i) => i);
}

abstract class CopyWith$Fragment$importSourceFields$snapshots<TRes> {
  factory CopyWith$Fragment$importSourceFields$snapshots(
    Fragment$importSourceFields$snapshots instance,
    TRes Function(Fragment$importSourceFields$snapshots) then,
  ) = _CopyWithImpl$Fragment$importSourceFields$snapshots;

  factory CopyWith$Fragment$importSourceFields$snapshots.stub(TRes res) =
      _CopyWithStubImpl$Fragment$importSourceFields$snapshots;

  TRes call({
    String? id,
    String? serviceId,
    String? serviceName,
    bool? isKnownService,
    DateTime? createdAt,
    Enum$BackupReason? reason,
    double? size,
    String? $__typename,
  });
}

class _CopyWithImpl$Fragment$importSourceFields$snapshots<TRes>
    implements CopyWith$Fragment$importSourceFields$snapshots<TRes> {
  _CopyWithImpl$Fragment$importSourceFields$snapshots(
    this._instance,
    this._then,
  );

  final Fragment$importSourceFields$snapshots _instance;

  final TRes Function(Fragment$importSourceFields$snapshots) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? serviceId = _undefined,
    Object? serviceName = _undefined,
    Object? isKnownService = _undefined,
    Object? createdAt = _undefined,
    Object? reason = _undefined,
    Object? size = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Fragment$importSourceFields$snapshots(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      serviceId: serviceId == _undefined || serviceId == null
          ? _instance.serviceId
          : (serviceId as String),
      serviceName: serviceName == _undefined || serviceName == null
          ? _instance.serviceName
          : (serviceName as String),
      isKnownService: isKnownService == _undefined || isKnownService == null
          ? _instance.isKnownService
          : (isKnownService as bool),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as DateTime),
      reason: reason == _undefined || reason == null
          ? _instance.reason
          : (reason as Enum$BackupReason),
      size: size == _undefined ? _instance.size : (size as double?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Fragment$importSourceFields$snapshots<TRes>
    implements CopyWith$Fragment$importSourceFields$snapshots<TRes> {
  _CopyWithStubImpl$Fragment$importSourceFields$snapshots(this._res);

  TRes _res;

  call({
    String? id,
    String? serviceId,
    String? serviceName,
    bool? isKnownService,
    DateTime? createdAt,
    Enum$BackupReason? reason,
    double? size,
    String? $__typename,
  }) => _res;
}

class Query$ImportSource {
  Query$ImportSource({required this.backup, this.$__typename = 'Query'});

  factory Query$ImportSource.fromJson(Map<String, dynamic> json) {
    final l$backup = json['backup'];
    final l$$__typename = json['__typename'];
    return Query$ImportSource(
      backup: Query$ImportSource$backup.fromJson(
        (l$backup as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$ImportSource$backup backup;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$backup = backup;
    _resultData['backup'] = l$backup.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$backup = backup;
    final l$$__typename = $__typename;
    return Object.hashAll([l$backup, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportSource || runtimeType != other.runtimeType) {
      return false;
    }
    final l$backup = backup;
    final lOther$backup = other.backup;
    if (l$backup != lOther$backup) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportSource on Query$ImportSource {
  CopyWith$Query$ImportSource<Query$ImportSource> get copyWith =>
      CopyWith$Query$ImportSource(this, (i) => i);
}

abstract class CopyWith$Query$ImportSource<TRes> {
  factory CopyWith$Query$ImportSource(
    Query$ImportSource instance,
    TRes Function(Query$ImportSource) then,
  ) = _CopyWithImpl$Query$ImportSource;

  factory CopyWith$Query$ImportSource.stub(TRes res) =
      _CopyWithStubImpl$Query$ImportSource;

  TRes call({Query$ImportSource$backup? backup, String? $__typename});
  CopyWith$Query$ImportSource$backup<TRes> get backup;
}

class _CopyWithImpl$Query$ImportSource<TRes>
    implements CopyWith$Query$ImportSource<TRes> {
  _CopyWithImpl$Query$ImportSource(this._instance, this._then);

  final Query$ImportSource _instance;

  final TRes Function(Query$ImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? backup = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$ImportSource(
          backup: backup == _undefined || backup == null
              ? _instance.backup
              : (backup as Query$ImportSource$backup),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$ImportSource$backup<TRes> get backup {
    final local$backup = _instance.backup;
    return CopyWith$Query$ImportSource$backup(
      local$backup,
      (e) => call(backup: e),
    );
  }
}

class _CopyWithStubImpl$Query$ImportSource<TRes>
    implements CopyWith$Query$ImportSource<TRes> {
  _CopyWithStubImpl$Query$ImportSource(this._res);

  TRes _res;

  call({Query$ImportSource$backup? backup, String? $__typename}) => _res;

  CopyWith$Query$ImportSource$backup<TRes> get backup =>
      CopyWith$Query$ImportSource$backup.stub(_res);
}

const documentNodeQueryImportSource = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ImportSource'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'backup'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'importSource'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'importSourceFields'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionimportSourceFields,
  ],
);
Query$ImportSource _parserFn$Query$ImportSource(Map<String, dynamic> data) =>
    Query$ImportSource.fromJson(data);
typedef OnQueryComplete$Query$ImportSource =
    FutureOr<void> Function(Map<String, dynamic>?, Query$ImportSource?);

class Options$Query$ImportSource
    extends graphql.QueryOptions<Query$ImportSource> {
  Options$Query$ImportSource({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ImportSource? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$ImportSource? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         pollInterval: pollInterval,
         context: context,
         onComplete: onComplete == null
             ? null
             : (data) => onComplete(
                 data,
                 data == null ? null : _parserFn$Query$ImportSource(data),
               ),
         onError: onError,
         document: documentNodeQueryImportSource,
         parserFn: _parserFn$Query$ImportSource,
       );

  final OnQueryComplete$Query$ImportSource? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$ImportSource
    extends graphql.WatchQueryOptions<Query$ImportSource> {
  WatchOptions$Query$ImportSource({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ImportSource? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryImportSource,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$ImportSource,
       );
}

class FetchMoreOptions$Query$ImportSource extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$ImportSource({
    required graphql.UpdateQuery updateQuery,
  }) : super(updateQuery: updateQuery, document: documentNodeQueryImportSource);
}

extension ClientExtension$Query$ImportSource on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$ImportSource>> query$ImportSource([
    Options$Query$ImportSource? options,
  ]) async => await this.query(options ?? Options$Query$ImportSource());

  graphql.ObservableQuery<Query$ImportSource> watchQuery$ImportSource([
    WatchOptions$Query$ImportSource? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$ImportSource());

  void writeQuery$ImportSource({
    required Query$ImportSource data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryImportSource),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$ImportSource? readQuery$ImportSource({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryImportSource),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$ImportSource.fromJson(result);
  }
}

class Query$ImportSource$backup {
  Query$ImportSource$backup({this.importSource, this.$__typename = 'Backup'});

  factory Query$ImportSource$backup.fromJson(Map<String, dynamic> json) {
    final l$importSource = json['importSource'];
    final l$$__typename = json['__typename'];
    return Query$ImportSource$backup(
      importSource: l$importSource == null
          ? null
          : Fragment$importSourceFields.fromJson(
              (l$importSource as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$importSourceFields? importSource;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$importSource = importSource;
    _resultData['importSource'] = l$importSource?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$importSource = importSource;
    final l$$__typename = $__typename;
    return Object.hashAll([l$importSource, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportSource$backup ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$importSource = importSource;
    final lOther$importSource = other.importSource;
    if (l$importSource != lOther$importSource) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportSource$backup
    on Query$ImportSource$backup {
  CopyWith$Query$ImportSource$backup<Query$ImportSource$backup> get copyWith =>
      CopyWith$Query$ImportSource$backup(this, (i) => i);
}

abstract class CopyWith$Query$ImportSource$backup<TRes> {
  factory CopyWith$Query$ImportSource$backup(
    Query$ImportSource$backup instance,
    TRes Function(Query$ImportSource$backup) then,
  ) = _CopyWithImpl$Query$ImportSource$backup;

  factory CopyWith$Query$ImportSource$backup.stub(TRes res) =
      _CopyWithStubImpl$Query$ImportSource$backup;

  TRes call({Fragment$importSourceFields? importSource, String? $__typename});
  CopyWith$Fragment$importSourceFields<TRes> get importSource;
}

class _CopyWithImpl$Query$ImportSource$backup<TRes>
    implements CopyWith$Query$ImportSource$backup<TRes> {
  _CopyWithImpl$Query$ImportSource$backup(this._instance, this._then);

  final Query$ImportSource$backup _instance;

  final TRes Function(Query$ImportSource$backup) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? importSource = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ImportSource$backup(
      importSource: importSource == _undefined
          ? _instance.importSource
          : (importSource as Fragment$importSourceFields?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$importSourceFields<TRes> get importSource {
    final local$importSource = _instance.importSource;
    return local$importSource == null
        ? CopyWith$Fragment$importSourceFields.stub(_then(_instance))
        : CopyWith$Fragment$importSourceFields(
            local$importSource,
            (e) => call(importSource: e),
          );
  }
}

class _CopyWithStubImpl$Query$ImportSource$backup<TRes>
    implements CopyWith$Query$ImportSource$backup<TRes> {
  _CopyWithStubImpl$Query$ImportSource$backup(this._res);

  TRes _res;

  call({Fragment$importSourceFields? importSource, String? $__typename}) =>
      _res;

  CopyWith$Fragment$importSourceFields<TRes> get importSource =>
      CopyWith$Fragment$importSourceFields.stub(_res);
}

class Variables$Query$ImportPreview {
  factory Variables$Query$ImportPreview({
    required String settingsSnapshotId,
    required List<String> serviceSnapshotIds,
  }) => Variables$Query$ImportPreview._({
    r'settingsSnapshotId': settingsSnapshotId,
    r'serviceSnapshotIds': serviceSnapshotIds,
  });

  Variables$Query$ImportPreview._(this._$data);

  factory Variables$Query$ImportPreview.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$settingsSnapshotId = data['settingsSnapshotId'];
    result$data['settingsSnapshotId'] = (l$settingsSnapshotId as String);
    final l$serviceSnapshotIds = data['serviceSnapshotIds'];
    result$data['serviceSnapshotIds'] = (l$serviceSnapshotIds as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    return Variables$Query$ImportPreview._(result$data);
  }

  Map<String, dynamic> _$data;

  String get settingsSnapshotId => (_$data['settingsSnapshotId'] as String);

  List<String> get serviceSnapshotIds =>
      (_$data['serviceSnapshotIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$settingsSnapshotId = settingsSnapshotId;
    result$data['settingsSnapshotId'] = l$settingsSnapshotId;
    final l$serviceSnapshotIds = serviceSnapshotIds;
    result$data['serviceSnapshotIds'] = l$serviceSnapshotIds
        .map((e) => e)
        .toList();
    return result$data;
  }

  CopyWith$Variables$Query$ImportPreview<Variables$Query$ImportPreview>
  get copyWith => CopyWith$Variables$Query$ImportPreview(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ImportPreview ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$settingsSnapshotId = settingsSnapshotId;
    final lOther$settingsSnapshotId = other.settingsSnapshotId;
    if (l$settingsSnapshotId != lOther$settingsSnapshotId) {
      return false;
    }
    final l$serviceSnapshotIds = serviceSnapshotIds;
    final lOther$serviceSnapshotIds = other.serviceSnapshotIds;
    if (l$serviceSnapshotIds.length != lOther$serviceSnapshotIds.length) {
      return false;
    }
    for (int i = 0; i < l$serviceSnapshotIds.length; i++) {
      final l$serviceSnapshotIds$entry = l$serviceSnapshotIds[i];
      final lOther$serviceSnapshotIds$entry = lOther$serviceSnapshotIds[i];
      if (l$serviceSnapshotIds$entry != lOther$serviceSnapshotIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$settingsSnapshotId = settingsSnapshotId;
    final l$serviceSnapshotIds = serviceSnapshotIds;
    return Object.hashAll([
      l$settingsSnapshotId,
      Object.hashAll(l$serviceSnapshotIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Variables$Query$ImportPreview<TRes> {
  factory CopyWith$Variables$Query$ImportPreview(
    Variables$Query$ImportPreview instance,
    TRes Function(Variables$Query$ImportPreview) then,
  ) = _CopyWithImpl$Variables$Query$ImportPreview;

  factory CopyWith$Variables$Query$ImportPreview.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$ImportPreview;

  TRes call({String? settingsSnapshotId, List<String>? serviceSnapshotIds});
}

class _CopyWithImpl$Variables$Query$ImportPreview<TRes>
    implements CopyWith$Variables$Query$ImportPreview<TRes> {
  _CopyWithImpl$Variables$Query$ImportPreview(this._instance, this._then);

  final Variables$Query$ImportPreview _instance;

  final TRes Function(Variables$Query$ImportPreview) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? settingsSnapshotId = _undefined,
    Object? serviceSnapshotIds = _undefined,
  }) => _then(
    Variables$Query$ImportPreview._({
      ..._instance._$data,
      if (settingsSnapshotId != _undefined && settingsSnapshotId != null)
        'settingsSnapshotId': (settingsSnapshotId as String),
      if (serviceSnapshotIds != _undefined && serviceSnapshotIds != null)
        'serviceSnapshotIds': (serviceSnapshotIds as List<String>),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$ImportPreview<TRes>
    implements CopyWith$Variables$Query$ImportPreview<TRes> {
  _CopyWithStubImpl$Variables$Query$ImportPreview(this._res);

  TRes _res;

  call({String? settingsSnapshotId, List<String>? serviceSnapshotIds}) => _res;
}

class Query$ImportPreview {
  Query$ImportPreview({required this.backup, this.$__typename = 'Query'});

  factory Query$ImportPreview.fromJson(Map<String, dynamic> json) {
    final l$backup = json['backup'];
    final l$$__typename = json['__typename'];
    return Query$ImportPreview(
      backup: Query$ImportPreview$backup.fromJson(
        (l$backup as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$ImportPreview$backup backup;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$backup = backup;
    _resultData['backup'] = l$backup.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$backup = backup;
    final l$$__typename = $__typename;
    return Object.hashAll([l$backup, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportPreview || runtimeType != other.runtimeType) {
      return false;
    }
    final l$backup = backup;
    final lOther$backup = other.backup;
    if (l$backup != lOther$backup) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportPreview on Query$ImportPreview {
  CopyWith$Query$ImportPreview<Query$ImportPreview> get copyWith =>
      CopyWith$Query$ImportPreview(this, (i) => i);
}

abstract class CopyWith$Query$ImportPreview<TRes> {
  factory CopyWith$Query$ImportPreview(
    Query$ImportPreview instance,
    TRes Function(Query$ImportPreview) then,
  ) = _CopyWithImpl$Query$ImportPreview;

  factory CopyWith$Query$ImportPreview.stub(TRes res) =
      _CopyWithStubImpl$Query$ImportPreview;

  TRes call({Query$ImportPreview$backup? backup, String? $__typename});
  CopyWith$Query$ImportPreview$backup<TRes> get backup;
}

class _CopyWithImpl$Query$ImportPreview<TRes>
    implements CopyWith$Query$ImportPreview<TRes> {
  _CopyWithImpl$Query$ImportPreview(this._instance, this._then);

  final Query$ImportPreview _instance;

  final TRes Function(Query$ImportPreview) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? backup = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$ImportPreview(
          backup: backup == _undefined || backup == null
              ? _instance.backup
              : (backup as Query$ImportPreview$backup),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$ImportPreview$backup<TRes> get backup {
    final local$backup = _instance.backup;
    return CopyWith$Query$ImportPreview$backup(
      local$backup,
      (e) => call(backup: e),
    );
  }
}

class _CopyWithStubImpl$Query$ImportPreview<TRes>
    implements CopyWith$Query$ImportPreview<TRes> {
  _CopyWithStubImpl$Query$ImportPreview(this._res);

  TRes _res;

  call({Query$ImportPreview$backup? backup, String? $__typename}) => _res;

  CopyWith$Query$ImportPreview$backup<TRes> get backup =>
      CopyWith$Query$ImportPreview$backup.stub(_res);
}

const documentNodeQueryImportPreview = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ImportPreview'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'settingsSnapshotId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'serviceSnapshotIds')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'String'),
              isNonNull: true,
            ),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'backup'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'importPreview'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'settingsSnapshotId'),
                      value: VariableNode(
                        name: NameNode(value: 'settingsSnapshotId'),
                      ),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'serviceSnapshotIds'),
                      value: VariableNode(
                        name: NameNode(value: 'serviceSnapshotIds'),
                      ),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'domain'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'torEnabled'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'isSameDomain'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'isSameTor'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'users'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'username'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'foundIn'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'existsHere'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'unreadableServices'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'problems'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'snapshotId'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'problem'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);
Query$ImportPreview _parserFn$Query$ImportPreview(Map<String, dynamic> data) =>
    Query$ImportPreview.fromJson(data);
typedef OnQueryComplete$Query$ImportPreview =
    FutureOr<void> Function(Map<String, dynamic>?, Query$ImportPreview?);

class Options$Query$ImportPreview
    extends graphql.QueryOptions<Query$ImportPreview> {
  Options$Query$ImportPreview({
    String? operationName,
    required Variables$Query$ImportPreview variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ImportPreview? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$ImportPreview? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         pollInterval: pollInterval,
         context: context,
         onComplete: onComplete == null
             ? null
             : (data) => onComplete(
                 data,
                 data == null ? null : _parserFn$Query$ImportPreview(data),
               ),
         onError: onError,
         document: documentNodeQueryImportPreview,
         parserFn: _parserFn$Query$ImportPreview,
       );

  final OnQueryComplete$Query$ImportPreview? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$ImportPreview
    extends graphql.WatchQueryOptions<Query$ImportPreview> {
  WatchOptions$Query$ImportPreview({
    String? operationName,
    required Variables$Query$ImportPreview variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ImportPreview? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryImportPreview,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$ImportPreview,
       );
}

class FetchMoreOptions$Query$ImportPreview extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$ImportPreview({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$ImportPreview variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryImportPreview,
       );
}

extension ClientExtension$Query$ImportPreview on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$ImportPreview>> query$ImportPreview(
    Options$Query$ImportPreview options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$ImportPreview> watchQuery$ImportPreview(
    WatchOptions$Query$ImportPreview options,
  ) => this.watchQuery(options);

  void writeQuery$ImportPreview({
    required Query$ImportPreview data,
    required Variables$Query$ImportPreview variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryImportPreview),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$ImportPreview? readQuery$ImportPreview({
    required Variables$Query$ImportPreview variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryImportPreview),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$ImportPreview.fromJson(result);
  }
}

class Query$ImportPreview$backup {
  Query$ImportPreview$backup({
    required this.importPreview,
    this.$__typename = 'Backup',
  });

  factory Query$ImportPreview$backup.fromJson(Map<String, dynamic> json) {
    final l$importPreview = json['importPreview'];
    final l$$__typename = json['__typename'];
    return Query$ImportPreview$backup(
      importPreview: Query$ImportPreview$backup$importPreview.fromJson(
        (l$importPreview as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$ImportPreview$backup$importPreview importPreview;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$importPreview = importPreview;
    _resultData['importPreview'] = l$importPreview.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$importPreview = importPreview;
    final l$$__typename = $__typename;
    return Object.hashAll([l$importPreview, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportPreview$backup ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$importPreview = importPreview;
    final lOther$importPreview = other.importPreview;
    if (l$importPreview != lOther$importPreview) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportPreview$backup
    on Query$ImportPreview$backup {
  CopyWith$Query$ImportPreview$backup<Query$ImportPreview$backup>
  get copyWith => CopyWith$Query$ImportPreview$backup(this, (i) => i);
}

abstract class CopyWith$Query$ImportPreview$backup<TRes> {
  factory CopyWith$Query$ImportPreview$backup(
    Query$ImportPreview$backup instance,
    TRes Function(Query$ImportPreview$backup) then,
  ) = _CopyWithImpl$Query$ImportPreview$backup;

  factory CopyWith$Query$ImportPreview$backup.stub(TRes res) =
      _CopyWithStubImpl$Query$ImportPreview$backup;

  TRes call({
    Query$ImportPreview$backup$importPreview? importPreview,
    String? $__typename,
  });
  CopyWith$Query$ImportPreview$backup$importPreview<TRes> get importPreview;
}

class _CopyWithImpl$Query$ImportPreview$backup<TRes>
    implements CopyWith$Query$ImportPreview$backup<TRes> {
  _CopyWithImpl$Query$ImportPreview$backup(this._instance, this._then);

  final Query$ImportPreview$backup _instance;

  final TRes Function(Query$ImportPreview$backup) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? importPreview = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ImportPreview$backup(
      importPreview: importPreview == _undefined || importPreview == null
          ? _instance.importPreview
          : (importPreview as Query$ImportPreview$backup$importPreview),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$ImportPreview$backup$importPreview<TRes> get importPreview {
    final local$importPreview = _instance.importPreview;
    return CopyWith$Query$ImportPreview$backup$importPreview(
      local$importPreview,
      (e) => call(importPreview: e),
    );
  }
}

class _CopyWithStubImpl$Query$ImportPreview$backup<TRes>
    implements CopyWith$Query$ImportPreview$backup<TRes> {
  _CopyWithStubImpl$Query$ImportPreview$backup(this._res);

  TRes _res;

  call({
    Query$ImportPreview$backup$importPreview? importPreview,
    String? $__typename,
  }) => _res;

  CopyWith$Query$ImportPreview$backup$importPreview<TRes> get importPreview =>
      CopyWith$Query$ImportPreview$backup$importPreview.stub(_res);
}

class Query$ImportPreview$backup$importPreview {
  Query$ImportPreview$backup$importPreview({
    this.domain,
    required this.torEnabled,
    required this.isSameDomain,
    required this.isSameTor,
    required this.users,
    required this.unreadableServices,
    required this.problems,
    this.$__typename = 'ImportPreview',
  });

  factory Query$ImportPreview$backup$importPreview.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$domain = json['domain'];
    final l$torEnabled = json['torEnabled'];
    final l$isSameDomain = json['isSameDomain'];
    final l$isSameTor = json['isSameTor'];
    final l$users = json['users'];
    final l$unreadableServices = json['unreadableServices'];
    final l$problems = json['problems'];
    final l$$__typename = json['__typename'];
    return Query$ImportPreview$backup$importPreview(
      domain: (l$domain as String?),
      torEnabled: (l$torEnabled as bool),
      isSameDomain: (l$isSameDomain as bool),
      isSameTor: (l$isSameTor as bool),
      users: (l$users as List<dynamic>)
          .map(
            (e) => Query$ImportPreview$backup$importPreview$users.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      unreadableServices: (l$unreadableServices as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      problems: (l$problems as List<dynamic>)
          .map(
            (e) => Query$ImportPreview$backup$importPreview$problems.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? domain;

  final bool torEnabled;

  final bool isSameDomain;

  final bool isSameTor;

  final List<Query$ImportPreview$backup$importPreview$users> users;

  final List<String> unreadableServices;

  final List<Query$ImportPreview$backup$importPreview$problems> problems;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$domain = domain;
    _resultData['domain'] = l$domain;
    final l$torEnabled = torEnabled;
    _resultData['torEnabled'] = l$torEnabled;
    final l$isSameDomain = isSameDomain;
    _resultData['isSameDomain'] = l$isSameDomain;
    final l$isSameTor = isSameTor;
    _resultData['isSameTor'] = l$isSameTor;
    final l$users = users;
    _resultData['users'] = l$users.map((e) => e.toJson()).toList();
    final l$unreadableServices = unreadableServices;
    _resultData['unreadableServices'] = l$unreadableServices
        .map((e) => e)
        .toList();
    final l$problems = problems;
    _resultData['problems'] = l$problems.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$domain = domain;
    final l$torEnabled = torEnabled;
    final l$isSameDomain = isSameDomain;
    final l$isSameTor = isSameTor;
    final l$users = users;
    final l$unreadableServices = unreadableServices;
    final l$problems = problems;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$domain,
      l$torEnabled,
      l$isSameDomain,
      l$isSameTor,
      Object.hashAll(l$users.map((v) => v)),
      Object.hashAll(l$unreadableServices.map((v) => v)),
      Object.hashAll(l$problems.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportPreview$backup$importPreview ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$domain = domain;
    final lOther$domain = other.domain;
    if (l$domain != lOther$domain) {
      return false;
    }
    final l$torEnabled = torEnabled;
    final lOther$torEnabled = other.torEnabled;
    if (l$torEnabled != lOther$torEnabled) {
      return false;
    }
    final l$isSameDomain = isSameDomain;
    final lOther$isSameDomain = other.isSameDomain;
    if (l$isSameDomain != lOther$isSameDomain) {
      return false;
    }
    final l$isSameTor = isSameTor;
    final lOther$isSameTor = other.isSameTor;
    if (l$isSameTor != lOther$isSameTor) {
      return false;
    }
    final l$users = users;
    final lOther$users = other.users;
    if (l$users.length != lOther$users.length) {
      return false;
    }
    for (int i = 0; i < l$users.length; i++) {
      final l$users$entry = l$users[i];
      final lOther$users$entry = lOther$users[i];
      if (l$users$entry != lOther$users$entry) {
        return false;
      }
    }
    final l$unreadableServices = unreadableServices;
    final lOther$unreadableServices = other.unreadableServices;
    if (l$unreadableServices.length != lOther$unreadableServices.length) {
      return false;
    }
    for (int i = 0; i < l$unreadableServices.length; i++) {
      final l$unreadableServices$entry = l$unreadableServices[i];
      final lOther$unreadableServices$entry = lOther$unreadableServices[i];
      if (l$unreadableServices$entry != lOther$unreadableServices$entry) {
        return false;
      }
    }
    final l$problems = problems;
    final lOther$problems = other.problems;
    if (l$problems.length != lOther$problems.length) {
      return false;
    }
    for (int i = 0; i < l$problems.length; i++) {
      final l$problems$entry = l$problems[i];
      final lOther$problems$entry = lOther$problems[i];
      if (l$problems$entry != lOther$problems$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportPreview$backup$importPreview
    on Query$ImportPreview$backup$importPreview {
  CopyWith$Query$ImportPreview$backup$importPreview<
    Query$ImportPreview$backup$importPreview
  >
  get copyWith =>
      CopyWith$Query$ImportPreview$backup$importPreview(this, (i) => i);
}

abstract class CopyWith$Query$ImportPreview$backup$importPreview<TRes> {
  factory CopyWith$Query$ImportPreview$backup$importPreview(
    Query$ImportPreview$backup$importPreview instance,
    TRes Function(Query$ImportPreview$backup$importPreview) then,
  ) = _CopyWithImpl$Query$ImportPreview$backup$importPreview;

  factory CopyWith$Query$ImportPreview$backup$importPreview.stub(TRes res) =
      _CopyWithStubImpl$Query$ImportPreview$backup$importPreview;

  TRes call({
    String? domain,
    bool? torEnabled,
    bool? isSameDomain,
    bool? isSameTor,
    List<Query$ImportPreview$backup$importPreview$users>? users,
    List<String>? unreadableServices,
    List<Query$ImportPreview$backup$importPreview$problems>? problems,
    String? $__typename,
  });
  TRes users(
    Iterable<Query$ImportPreview$backup$importPreview$users> Function(
      Iterable<
        CopyWith$Query$ImportPreview$backup$importPreview$users<
          Query$ImportPreview$backup$importPreview$users
        >
      >,
    )
    _fn,
  );
  TRes problems(
    Iterable<Query$ImportPreview$backup$importPreview$problems> Function(
      Iterable<
        CopyWith$Query$ImportPreview$backup$importPreview$problems<
          Query$ImportPreview$backup$importPreview$problems
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$ImportPreview$backup$importPreview<TRes>
    implements CopyWith$Query$ImportPreview$backup$importPreview<TRes> {
  _CopyWithImpl$Query$ImportPreview$backup$importPreview(
    this._instance,
    this._then,
  );

  final Query$ImportPreview$backup$importPreview _instance;

  final TRes Function(Query$ImportPreview$backup$importPreview) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? domain = _undefined,
    Object? torEnabled = _undefined,
    Object? isSameDomain = _undefined,
    Object? isSameTor = _undefined,
    Object? users = _undefined,
    Object? unreadableServices = _undefined,
    Object? problems = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ImportPreview$backup$importPreview(
      domain: domain == _undefined ? _instance.domain : (domain as String?),
      torEnabled: torEnabled == _undefined || torEnabled == null
          ? _instance.torEnabled
          : (torEnabled as bool),
      isSameDomain: isSameDomain == _undefined || isSameDomain == null
          ? _instance.isSameDomain
          : (isSameDomain as bool),
      isSameTor: isSameTor == _undefined || isSameTor == null
          ? _instance.isSameTor
          : (isSameTor as bool),
      users: users == _undefined || users == null
          ? _instance.users
          : (users as List<Query$ImportPreview$backup$importPreview$users>),
      unreadableServices:
          unreadableServices == _undefined || unreadableServices == null
          ? _instance.unreadableServices
          : (unreadableServices as List<String>),
      problems: problems == _undefined || problems == null
          ? _instance.problems
          : (problems
                as List<Query$ImportPreview$backup$importPreview$problems>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes users(
    Iterable<Query$ImportPreview$backup$importPreview$users> Function(
      Iterable<
        CopyWith$Query$ImportPreview$backup$importPreview$users<
          Query$ImportPreview$backup$importPreview$users
        >
      >,
    )
    _fn,
  ) => call(
    users: _fn(
      _instance.users.map(
        (e) => CopyWith$Query$ImportPreview$backup$importPreview$users(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );

  TRes problems(
    Iterable<Query$ImportPreview$backup$importPreview$problems> Function(
      Iterable<
        CopyWith$Query$ImportPreview$backup$importPreview$problems<
          Query$ImportPreview$backup$importPreview$problems
        >
      >,
    )
    _fn,
  ) => call(
    problems: _fn(
      _instance.problems.map(
        (e) => CopyWith$Query$ImportPreview$backup$importPreview$problems(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$ImportPreview$backup$importPreview<TRes>
    implements CopyWith$Query$ImportPreview$backup$importPreview<TRes> {
  _CopyWithStubImpl$Query$ImportPreview$backup$importPreview(this._res);

  TRes _res;

  call({
    String? domain,
    bool? torEnabled,
    bool? isSameDomain,
    bool? isSameTor,
    List<Query$ImportPreview$backup$importPreview$users>? users,
    List<String>? unreadableServices,
    List<Query$ImportPreview$backup$importPreview$problems>? problems,
    String? $__typename,
  }) => _res;

  users(_fn) => _res;

  problems(_fn) => _res;
}

class Query$ImportPreview$backup$importPreview$users {
  Query$ImportPreview$backup$importPreview$users({
    required this.username,
    required this.foundIn,
    required this.existsHere,
    this.$__typename = 'ImportUser',
  });

  factory Query$ImportPreview$backup$importPreview$users.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$username = json['username'];
    final l$foundIn = json['foundIn'];
    final l$existsHere = json['existsHere'];
    final l$$__typename = json['__typename'];
    return Query$ImportPreview$backup$importPreview$users(
      username: (l$username as String),
      foundIn: (l$foundIn as List<dynamic>).map((e) => (e as String)).toList(),
      existsHere: (l$existsHere as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String username;

  final List<String> foundIn;

  final bool existsHere;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$username = username;
    _resultData['username'] = l$username;
    final l$foundIn = foundIn;
    _resultData['foundIn'] = l$foundIn.map((e) => e).toList();
    final l$existsHere = existsHere;
    _resultData['existsHere'] = l$existsHere;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$username = username;
    final l$foundIn = foundIn;
    final l$existsHere = existsHere;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$username,
      Object.hashAll(l$foundIn.map((v) => v)),
      l$existsHere,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportPreview$backup$importPreview$users ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$foundIn = foundIn;
    final lOther$foundIn = other.foundIn;
    if (l$foundIn.length != lOther$foundIn.length) {
      return false;
    }
    for (int i = 0; i < l$foundIn.length; i++) {
      final l$foundIn$entry = l$foundIn[i];
      final lOther$foundIn$entry = lOther$foundIn[i];
      if (l$foundIn$entry != lOther$foundIn$entry) {
        return false;
      }
    }
    final l$existsHere = existsHere;
    final lOther$existsHere = other.existsHere;
    if (l$existsHere != lOther$existsHere) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportPreview$backup$importPreview$users
    on Query$ImportPreview$backup$importPreview$users {
  CopyWith$Query$ImportPreview$backup$importPreview$users<
    Query$ImportPreview$backup$importPreview$users
  >
  get copyWith =>
      CopyWith$Query$ImportPreview$backup$importPreview$users(this, (i) => i);
}

abstract class CopyWith$Query$ImportPreview$backup$importPreview$users<TRes> {
  factory CopyWith$Query$ImportPreview$backup$importPreview$users(
    Query$ImportPreview$backup$importPreview$users instance,
    TRes Function(Query$ImportPreview$backup$importPreview$users) then,
  ) = _CopyWithImpl$Query$ImportPreview$backup$importPreview$users;

  factory CopyWith$Query$ImportPreview$backup$importPreview$users.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$users;

  TRes call({
    String? username,
    List<String>? foundIn,
    bool? existsHere,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$ImportPreview$backup$importPreview$users<TRes>
    implements CopyWith$Query$ImportPreview$backup$importPreview$users<TRes> {
  _CopyWithImpl$Query$ImportPreview$backup$importPreview$users(
    this._instance,
    this._then,
  );

  final Query$ImportPreview$backup$importPreview$users _instance;

  final TRes Function(Query$ImportPreview$backup$importPreview$users) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? username = _undefined,
    Object? foundIn = _undefined,
    Object? existsHere = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ImportPreview$backup$importPreview$users(
      username: username == _undefined || username == null
          ? _instance.username
          : (username as String),
      foundIn: foundIn == _undefined || foundIn == null
          ? _instance.foundIn
          : (foundIn as List<String>),
      existsHere: existsHere == _undefined || existsHere == null
          ? _instance.existsHere
          : (existsHere as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$users<TRes>
    implements CopyWith$Query$ImportPreview$backup$importPreview$users<TRes> {
  _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$users(this._res);

  TRes _res;

  call({
    String? username,
    List<String>? foundIn,
    bool? existsHere,
    String? $__typename,
  }) => _res;
}

class Query$ImportPreview$backup$importPreview$problems {
  Query$ImportPreview$backup$importPreview$problems({
    required this.snapshotId,
    required this.problem,
    this.$__typename = 'ImportServiceProblem',
  });

  factory Query$ImportPreview$backup$importPreview$problems.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$snapshotId = json['snapshotId'];
    final l$problem = json['problem'];
    final l$$__typename = json['__typename'];
    return Query$ImportPreview$backup$importPreview$problems(
      snapshotId: (l$snapshotId as String),
      problem: (l$problem as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String snapshotId;

  final String problem;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$snapshotId = snapshotId;
    _resultData['snapshotId'] = l$snapshotId;
    final l$problem = problem;
    _resultData['problem'] = l$problem;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$snapshotId = snapshotId;
    final l$problem = problem;
    final l$$__typename = $__typename;
    return Object.hashAll([l$snapshotId, l$problem, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ImportPreview$backup$importPreview$problems ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$snapshotId = snapshotId;
    final lOther$snapshotId = other.snapshotId;
    if (l$snapshotId != lOther$snapshotId) {
      return false;
    }
    final l$problem = problem;
    final lOther$problem = other.problem;
    if (l$problem != lOther$problem) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ImportPreview$backup$importPreview$problems
    on Query$ImportPreview$backup$importPreview$problems {
  CopyWith$Query$ImportPreview$backup$importPreview$problems<
    Query$ImportPreview$backup$importPreview$problems
  >
  get copyWith => CopyWith$Query$ImportPreview$backup$importPreview$problems(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$ImportPreview$backup$importPreview$problems<
  TRes
> {
  factory CopyWith$Query$ImportPreview$backup$importPreview$problems(
    Query$ImportPreview$backup$importPreview$problems instance,
    TRes Function(Query$ImportPreview$backup$importPreview$problems) then,
  ) = _CopyWithImpl$Query$ImportPreview$backup$importPreview$problems;

  factory CopyWith$Query$ImportPreview$backup$importPreview$problems.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$problems;

  TRes call({String? snapshotId, String? problem, String? $__typename});
}

class _CopyWithImpl$Query$ImportPreview$backup$importPreview$problems<TRes>
    implements
        CopyWith$Query$ImportPreview$backup$importPreview$problems<TRes> {
  _CopyWithImpl$Query$ImportPreview$backup$importPreview$problems(
    this._instance,
    this._then,
  );

  final Query$ImportPreview$backup$importPreview$problems _instance;

  final TRes Function(Query$ImportPreview$backup$importPreview$problems) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? snapshotId = _undefined,
    Object? problem = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ImportPreview$backup$importPreview$problems(
      snapshotId: snapshotId == _undefined || snapshotId == null
          ? _instance.snapshotId
          : (snapshotId as String),
      problem: problem == _undefined || problem == null
          ? _instance.problem
          : (problem as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$problems<TRes>
    implements
        CopyWith$Query$ImportPreview$backup$importPreview$problems<TRes> {
  _CopyWithStubImpl$Query$ImportPreview$backup$importPreview$problems(
    this._res,
  );

  TRes _res;

  call({String? snapshotId, String? problem, String? $__typename}) => _res;
}

class Variables$Mutation$ConnectImportSource {
  factory Variables$Mutation$ConnectImportSource({
    required Input$InitializeRepositoryInput repository,
  }) => Variables$Mutation$ConnectImportSource._({r'repository': repository});

  Variables$Mutation$ConnectImportSource._(this._$data);

  factory Variables$Mutation$ConnectImportSource.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$repository = data['repository'];
    result$data['repository'] = Input$InitializeRepositoryInput.fromJson(
      (l$repository as Map<String, dynamic>),
    );
    return Variables$Mutation$ConnectImportSource._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$InitializeRepositoryInput get repository =>
      (_$data['repository'] as Input$InitializeRepositoryInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$repository = repository;
    result$data['repository'] = l$repository.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$ConnectImportSource<
    Variables$Mutation$ConnectImportSource
  >
  get copyWith =>
      CopyWith$Variables$Mutation$ConnectImportSource(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$ConnectImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$repository = repository;
    final lOther$repository = other.repository;
    if (l$repository != lOther$repository) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$repository = repository;
    return Object.hashAll([l$repository]);
  }
}

abstract class CopyWith$Variables$Mutation$ConnectImportSource<TRes> {
  factory CopyWith$Variables$Mutation$ConnectImportSource(
    Variables$Mutation$ConnectImportSource instance,
    TRes Function(Variables$Mutation$ConnectImportSource) then,
  ) = _CopyWithImpl$Variables$Mutation$ConnectImportSource;

  factory CopyWith$Variables$Mutation$ConnectImportSource.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ConnectImportSource;

  TRes call({Input$InitializeRepositoryInput? repository});
}

class _CopyWithImpl$Variables$Mutation$ConnectImportSource<TRes>
    implements CopyWith$Variables$Mutation$ConnectImportSource<TRes> {
  _CopyWithImpl$Variables$Mutation$ConnectImportSource(
    this._instance,
    this._then,
  );

  final Variables$Mutation$ConnectImportSource _instance;

  final TRes Function(Variables$Mutation$ConnectImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? repository = _undefined}) => _then(
    Variables$Mutation$ConnectImportSource._({
      ..._instance._$data,
      if (repository != _undefined && repository != null)
        'repository': (repository as Input$InitializeRepositoryInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$ConnectImportSource<TRes>
    implements CopyWith$Variables$Mutation$ConnectImportSource<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ConnectImportSource(this._res);

  TRes _res;

  call({Input$InitializeRepositoryInput? repository}) => _res;
}

class Mutation$ConnectImportSource {
  Mutation$ConnectImportSource({
    required this.backup,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ConnectImportSource.fromJson(Map<String, dynamic> json) {
    final l$backup = json['backup'];
    final l$$__typename = json['__typename'];
    return Mutation$ConnectImportSource(
      backup: Mutation$ConnectImportSource$backup.fromJson(
        (l$backup as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ConnectImportSource$backup backup;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$backup = backup;
    _resultData['backup'] = l$backup.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$backup = backup;
    final l$$__typename = $__typename;
    return Object.hashAll([l$backup, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ConnectImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$backup = backup;
    final lOther$backup = other.backup;
    if (l$backup != lOther$backup) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$ConnectImportSource
    on Mutation$ConnectImportSource {
  CopyWith$Mutation$ConnectImportSource<Mutation$ConnectImportSource>
  get copyWith => CopyWith$Mutation$ConnectImportSource(this, (i) => i);
}

abstract class CopyWith$Mutation$ConnectImportSource<TRes> {
  factory CopyWith$Mutation$ConnectImportSource(
    Mutation$ConnectImportSource instance,
    TRes Function(Mutation$ConnectImportSource) then,
  ) = _CopyWithImpl$Mutation$ConnectImportSource;

  factory CopyWith$Mutation$ConnectImportSource.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ConnectImportSource;

  TRes call({Mutation$ConnectImportSource$backup? backup, String? $__typename});
  CopyWith$Mutation$ConnectImportSource$backup<TRes> get backup;
}

class _CopyWithImpl$Mutation$ConnectImportSource<TRes>
    implements CopyWith$Mutation$ConnectImportSource<TRes> {
  _CopyWithImpl$Mutation$ConnectImportSource(this._instance, this._then);

  final Mutation$ConnectImportSource _instance;

  final TRes Function(Mutation$ConnectImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? backup = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$ConnectImportSource(
          backup: backup == _undefined || backup == null
              ? _instance.backup
              : (backup as Mutation$ConnectImportSource$backup),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Mutation$ConnectImportSource$backup<TRes> get backup {
    final local$backup = _instance.backup;
    return CopyWith$Mutation$ConnectImportSource$backup(
      local$backup,
      (e) => call(backup: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$ConnectImportSource<TRes>
    implements CopyWith$Mutation$ConnectImportSource<TRes> {
  _CopyWithStubImpl$Mutation$ConnectImportSource(this._res);

  TRes _res;

  call({Mutation$ConnectImportSource$backup? backup, String? $__typename}) =>
      _res;

  CopyWith$Mutation$ConnectImportSource$backup<TRes> get backup =>
      CopyWith$Mutation$ConnectImportSource$backup.stub(_res);
}

const documentNodeMutationConnectImportSource = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'ConnectImportSource'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'repository')),
          type: NamedTypeNode(
            name: NameNode(value: 'InitializeRepositoryInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'backup'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'connectImportSource'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'repository'),
                      value: VariableNode(name: NameNode(value: 'repository')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'basicMutationReturnFields'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: 'importSource'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'importSourceFields'),
                              directives: [],
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionbasicMutationReturnFields,
    fragmentDefinitionimportSourceFields,
  ],
);
Mutation$ConnectImportSource _parserFn$Mutation$ConnectImportSource(
  Map<String, dynamic> data,
) => Mutation$ConnectImportSource.fromJson(data);
typedef OnMutationCompleted$Mutation$ConnectImportSource =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$ConnectImportSource?,
    );

class Options$Mutation$ConnectImportSource
    extends graphql.MutationOptions<Mutation$ConnectImportSource> {
  Options$Mutation$ConnectImportSource({
    String? operationName,
    required Variables$Mutation$ConnectImportSource variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ConnectImportSource? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ConnectImportSource? onCompleted,
    graphql.OnMutationUpdate<Mutation$ConnectImportSource>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$ConnectImportSource(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationConnectImportSource,
         parserFn: _parserFn$Mutation$ConnectImportSource,
       );

  final OnMutationCompleted$Mutation$ConnectImportSource? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$ConnectImportSource
    extends graphql.WatchQueryOptions<Mutation$ConnectImportSource> {
  WatchOptions$Mutation$ConnectImportSource({
    String? operationName,
    required Variables$Mutation$ConnectImportSource variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ConnectImportSource? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationConnectImportSource,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$ConnectImportSource,
       );
}

extension ClientExtension$Mutation$ConnectImportSource
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ConnectImportSource>>
  mutate$ConnectImportSource(
    Options$Mutation$ConnectImportSource options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$ConnectImportSource>
  watchMutation$ConnectImportSource(
    WatchOptions$Mutation$ConnectImportSource options,
  ) => this.watchMutation(options);
}

class Mutation$ConnectImportSource$backup {
  Mutation$ConnectImportSource$backup({
    required this.connectImportSource,
    this.$__typename = 'BackupMutations',
  });

  factory Mutation$ConnectImportSource$backup.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$connectImportSource = json['connectImportSource'];
    final l$$__typename = json['__typename'];
    return Mutation$ConnectImportSource$backup(
      connectImportSource:
          Mutation$ConnectImportSource$backup$connectImportSource.fromJson(
            (l$connectImportSource as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ConnectImportSource$backup$connectImportSource
  connectImportSource;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$connectImportSource = connectImportSource;
    _resultData['connectImportSource'] = l$connectImportSource.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$connectImportSource = connectImportSource;
    final l$$__typename = $__typename;
    return Object.hashAll([l$connectImportSource, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ConnectImportSource$backup ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$connectImportSource = connectImportSource;
    final lOther$connectImportSource = other.connectImportSource;
    if (l$connectImportSource != lOther$connectImportSource) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$ConnectImportSource$backup
    on Mutation$ConnectImportSource$backup {
  CopyWith$Mutation$ConnectImportSource$backup<
    Mutation$ConnectImportSource$backup
  >
  get copyWith => CopyWith$Mutation$ConnectImportSource$backup(this, (i) => i);
}

abstract class CopyWith$Mutation$ConnectImportSource$backup<TRes> {
  factory CopyWith$Mutation$ConnectImportSource$backup(
    Mutation$ConnectImportSource$backup instance,
    TRes Function(Mutation$ConnectImportSource$backup) then,
  ) = _CopyWithImpl$Mutation$ConnectImportSource$backup;

  factory CopyWith$Mutation$ConnectImportSource$backup.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ConnectImportSource$backup;

  TRes call({
    Mutation$ConnectImportSource$backup$connectImportSource?
    connectImportSource,
    String? $__typename,
  });
  CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<TRes>
  get connectImportSource;
}

class _CopyWithImpl$Mutation$ConnectImportSource$backup<TRes>
    implements CopyWith$Mutation$ConnectImportSource$backup<TRes> {
  _CopyWithImpl$Mutation$ConnectImportSource$backup(this._instance, this._then);

  final Mutation$ConnectImportSource$backup _instance;

  final TRes Function(Mutation$ConnectImportSource$backup) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? connectImportSource = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$ConnectImportSource$backup(
      connectImportSource:
          connectImportSource == _undefined || connectImportSource == null
          ? _instance.connectImportSource
          : (connectImportSource
                as Mutation$ConnectImportSource$backup$connectImportSource),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<TRes>
  get connectImportSource {
    final local$connectImportSource = _instance.connectImportSource;
    return CopyWith$Mutation$ConnectImportSource$backup$connectImportSource(
      local$connectImportSource,
      (e) => call(connectImportSource: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$ConnectImportSource$backup<TRes>
    implements CopyWith$Mutation$ConnectImportSource$backup<TRes> {
  _CopyWithStubImpl$Mutation$ConnectImportSource$backup(this._res);

  TRes _res;

  call({
    Mutation$ConnectImportSource$backup$connectImportSource?
    connectImportSource,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<TRes>
  get connectImportSource =>
      CopyWith$Mutation$ConnectImportSource$backup$connectImportSource.stub(
        _res,
      );
}

class Mutation$ConnectImportSource$backup$connectImportSource
    implements Fragment$basicMutationReturnFields$$ImportSourceReturn {
  Mutation$ConnectImportSource$backup$connectImportSource({
    required this.code,
    required this.message,
    required this.success,
    this.$__typename = 'ImportSourceReturn',
    this.importSource,
  });

  factory Mutation$ConnectImportSource$backup$connectImportSource.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$code = json['code'];
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    final l$importSource = json['importSource'];
    return Mutation$ConnectImportSource$backup$connectImportSource(
      code: (l$code as int),
      message: (l$message as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
      importSource: l$importSource == null
          ? null
          : Fragment$importSourceFields.fromJson(
              (l$importSource as Map<String, dynamic>),
            ),
    );
  }

  final int code;

  final String message;

  final bool success;

  final String $__typename;

  final Fragment$importSourceFields? importSource;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    final l$importSource = importSource;
    _resultData['importSource'] = l$importSource?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    final l$importSource = importSource;
    return Object.hashAll([
      l$code,
      l$message,
      l$success,
      l$$__typename,
      l$importSource,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ConnectImportSource$backup$connectImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    final l$importSource = importSource;
    final lOther$importSource = other.importSource;
    if (l$importSource != lOther$importSource) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$ConnectImportSource$backup$connectImportSource
    on Mutation$ConnectImportSource$backup$connectImportSource {
  CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<
    Mutation$ConnectImportSource$backup$connectImportSource
  >
  get copyWith =>
      CopyWith$Mutation$ConnectImportSource$backup$connectImportSource(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<
  TRes
> {
  factory CopyWith$Mutation$ConnectImportSource$backup$connectImportSource(
    Mutation$ConnectImportSource$backup$connectImportSource instance,
    TRes Function(Mutation$ConnectImportSource$backup$connectImportSource) then,
  ) = _CopyWithImpl$Mutation$ConnectImportSource$backup$connectImportSource;

  factory CopyWith$Mutation$ConnectImportSource$backup$connectImportSource.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$ConnectImportSource$backup$connectImportSource;

  TRes call({
    int? code,
    String? message,
    bool? success,
    String? $__typename,
    Fragment$importSourceFields? importSource,
  });
  CopyWith$Fragment$importSourceFields<TRes> get importSource;
}

class _CopyWithImpl$Mutation$ConnectImportSource$backup$connectImportSource<
  TRes
>
    implements
        CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<TRes> {
  _CopyWithImpl$Mutation$ConnectImportSource$backup$connectImportSource(
    this._instance,
    this._then,
  );

  final Mutation$ConnectImportSource$backup$connectImportSource _instance;

  final TRes Function(Mutation$ConnectImportSource$backup$connectImportSource)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
    Object? importSource = _undefined,
  }) => _then(
    Mutation$ConnectImportSource$backup$connectImportSource(
      code: code == _undefined || code == null ? _instance.code : (code as int),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
      importSource: importSource == _undefined
          ? _instance.importSource
          : (importSource as Fragment$importSourceFields?),
    ),
  );

  CopyWith$Fragment$importSourceFields<TRes> get importSource {
    final local$importSource = _instance.importSource;
    return local$importSource == null
        ? CopyWith$Fragment$importSourceFields.stub(_then(_instance))
        : CopyWith$Fragment$importSourceFields(
            local$importSource,
            (e) => call(importSource: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$ConnectImportSource$backup$connectImportSource<
  TRes
>
    implements
        CopyWith$Mutation$ConnectImportSource$backup$connectImportSource<TRes> {
  _CopyWithStubImpl$Mutation$ConnectImportSource$backup$connectImportSource(
    this._res,
  );

  TRes _res;

  call({
    int? code,
    String? message,
    bool? success,
    String? $__typename,
    Fragment$importSourceFields? importSource,
  }) => _res;

  CopyWith$Fragment$importSourceFields<TRes> get importSource =>
      CopyWith$Fragment$importSourceFields.stub(_res);
}

class Mutation$DisconnectImportSource {
  Mutation$DisconnectImportSource({
    required this.backup,
    this.$__typename = 'Mutation',
  });

  factory Mutation$DisconnectImportSource.fromJson(Map<String, dynamic> json) {
    final l$backup = json['backup'];
    final l$$__typename = json['__typename'];
    return Mutation$DisconnectImportSource(
      backup: Mutation$DisconnectImportSource$backup.fromJson(
        (l$backup as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$DisconnectImportSource$backup backup;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$backup = backup;
    _resultData['backup'] = l$backup.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$backup = backup;
    final l$$__typename = $__typename;
    return Object.hashAll([l$backup, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$DisconnectImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$backup = backup;
    final lOther$backup = other.backup;
    if (l$backup != lOther$backup) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$DisconnectImportSource
    on Mutation$DisconnectImportSource {
  CopyWith$Mutation$DisconnectImportSource<Mutation$DisconnectImportSource>
  get copyWith => CopyWith$Mutation$DisconnectImportSource(this, (i) => i);
}

abstract class CopyWith$Mutation$DisconnectImportSource<TRes> {
  factory CopyWith$Mutation$DisconnectImportSource(
    Mutation$DisconnectImportSource instance,
    TRes Function(Mutation$DisconnectImportSource) then,
  ) = _CopyWithImpl$Mutation$DisconnectImportSource;

  factory CopyWith$Mutation$DisconnectImportSource.stub(TRes res) =
      _CopyWithStubImpl$Mutation$DisconnectImportSource;

  TRes call({
    Mutation$DisconnectImportSource$backup? backup,
    String? $__typename,
  });
  CopyWith$Mutation$DisconnectImportSource$backup<TRes> get backup;
}

class _CopyWithImpl$Mutation$DisconnectImportSource<TRes>
    implements CopyWith$Mutation$DisconnectImportSource<TRes> {
  _CopyWithImpl$Mutation$DisconnectImportSource(this._instance, this._then);

  final Mutation$DisconnectImportSource _instance;

  final TRes Function(Mutation$DisconnectImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? backup = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$DisconnectImportSource(
          backup: backup == _undefined || backup == null
              ? _instance.backup
              : (backup as Mutation$DisconnectImportSource$backup),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Mutation$DisconnectImportSource$backup<TRes> get backup {
    final local$backup = _instance.backup;
    return CopyWith$Mutation$DisconnectImportSource$backup(
      local$backup,
      (e) => call(backup: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$DisconnectImportSource<TRes>
    implements CopyWith$Mutation$DisconnectImportSource<TRes> {
  _CopyWithStubImpl$Mutation$DisconnectImportSource(this._res);

  TRes _res;

  call({Mutation$DisconnectImportSource$backup? backup, String? $__typename}) =>
      _res;

  CopyWith$Mutation$DisconnectImportSource$backup<TRes> get backup =>
      CopyWith$Mutation$DisconnectImportSource$backup.stub(_res);
}

const documentNodeMutationDisconnectImportSource = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'DisconnectImportSource'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'backup'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'disconnectImportSource'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'basicMutationReturnFields'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionbasicMutationReturnFields,
  ],
);
Mutation$DisconnectImportSource _parserFn$Mutation$DisconnectImportSource(
  Map<String, dynamic> data,
) => Mutation$DisconnectImportSource.fromJson(data);
typedef OnMutationCompleted$Mutation$DisconnectImportSource =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$DisconnectImportSource?,
    );

class Options$Mutation$DisconnectImportSource
    extends graphql.MutationOptions<Mutation$DisconnectImportSource> {
  Options$Mutation$DisconnectImportSource({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$DisconnectImportSource? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$DisconnectImportSource? onCompleted,
    graphql.OnMutationUpdate<Mutation$DisconnectImportSource>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$DisconnectImportSource(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationDisconnectImportSource,
         parserFn: _parserFn$Mutation$DisconnectImportSource,
       );

  final OnMutationCompleted$Mutation$DisconnectImportSource?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$DisconnectImportSource
    extends graphql.WatchQueryOptions<Mutation$DisconnectImportSource> {
  WatchOptions$Mutation$DisconnectImportSource({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$DisconnectImportSource? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationDisconnectImportSource,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$DisconnectImportSource,
       );
}

extension ClientExtension$Mutation$DisconnectImportSource
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$DisconnectImportSource>>
  mutate$DisconnectImportSource([
    Options$Mutation$DisconnectImportSource? options,
  ]) async =>
      await this.mutate(options ?? Options$Mutation$DisconnectImportSource());

  graphql.ObservableQuery<Mutation$DisconnectImportSource>
  watchMutation$DisconnectImportSource([
    WatchOptions$Mutation$DisconnectImportSource? options,
  ]) => this.watchMutation(
    options ?? WatchOptions$Mutation$DisconnectImportSource(),
  );
}

class Mutation$DisconnectImportSource$backup {
  Mutation$DisconnectImportSource$backup({
    required this.disconnectImportSource,
    this.$__typename = 'BackupMutations',
  });

  factory Mutation$DisconnectImportSource$backup.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$disconnectImportSource = json['disconnectImportSource'];
    final l$$__typename = json['__typename'];
    return Mutation$DisconnectImportSource$backup(
      disconnectImportSource:
          Mutation$DisconnectImportSource$backup$disconnectImportSource.fromJson(
            (l$disconnectImportSource as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$DisconnectImportSource$backup$disconnectImportSource
  disconnectImportSource;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$disconnectImportSource = disconnectImportSource;
    _resultData['disconnectImportSource'] = l$disconnectImportSource.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$disconnectImportSource = disconnectImportSource;
    final l$$__typename = $__typename;
    return Object.hashAll([l$disconnectImportSource, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$DisconnectImportSource$backup ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$disconnectImportSource = disconnectImportSource;
    final lOther$disconnectImportSource = other.disconnectImportSource;
    if (l$disconnectImportSource != lOther$disconnectImportSource) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$DisconnectImportSource$backup
    on Mutation$DisconnectImportSource$backup {
  CopyWith$Mutation$DisconnectImportSource$backup<
    Mutation$DisconnectImportSource$backup
  >
  get copyWith =>
      CopyWith$Mutation$DisconnectImportSource$backup(this, (i) => i);
}

abstract class CopyWith$Mutation$DisconnectImportSource$backup<TRes> {
  factory CopyWith$Mutation$DisconnectImportSource$backup(
    Mutation$DisconnectImportSource$backup instance,
    TRes Function(Mutation$DisconnectImportSource$backup) then,
  ) = _CopyWithImpl$Mutation$DisconnectImportSource$backup;

  factory CopyWith$Mutation$DisconnectImportSource$backup.stub(TRes res) =
      _CopyWithStubImpl$Mutation$DisconnectImportSource$backup;

  TRes call({
    Mutation$DisconnectImportSource$backup$disconnectImportSource?
    disconnectImportSource,
    String? $__typename,
  });
  CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<TRes>
  get disconnectImportSource;
}

class _CopyWithImpl$Mutation$DisconnectImportSource$backup<TRes>
    implements CopyWith$Mutation$DisconnectImportSource$backup<TRes> {
  _CopyWithImpl$Mutation$DisconnectImportSource$backup(
    this._instance,
    this._then,
  );

  final Mutation$DisconnectImportSource$backup _instance;

  final TRes Function(Mutation$DisconnectImportSource$backup) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? disconnectImportSource = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$DisconnectImportSource$backup(
      disconnectImportSource:
          disconnectImportSource == _undefined || disconnectImportSource == null
          ? _instance.disconnectImportSource
          : (disconnectImportSource
                as Mutation$DisconnectImportSource$backup$disconnectImportSource),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<TRes>
  get disconnectImportSource {
    final local$disconnectImportSource = _instance.disconnectImportSource;
    return CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource(
      local$disconnectImportSource,
      (e) => call(disconnectImportSource: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$DisconnectImportSource$backup<TRes>
    implements CopyWith$Mutation$DisconnectImportSource$backup<TRes> {
  _CopyWithStubImpl$Mutation$DisconnectImportSource$backup(this._res);

  TRes _res;

  call({
    Mutation$DisconnectImportSource$backup$disconnectImportSource?
    disconnectImportSource,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<TRes>
  get disconnectImportSource =>
      CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource.stub(
        _res,
      );
}

class Mutation$DisconnectImportSource$backup$disconnectImportSource
    implements Fragment$basicMutationReturnFields$$GenericMutationReturn {
  Mutation$DisconnectImportSource$backup$disconnectImportSource({
    required this.code,
    required this.message,
    required this.success,
    this.$__typename = 'GenericMutationReturn',
  });

  factory Mutation$DisconnectImportSource$backup$disconnectImportSource.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$code = json['code'];
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    return Mutation$DisconnectImportSource$backup$disconnectImportSource(
      code: (l$code as int),
      message: (l$message as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final int code;

  final String message;

  final bool success;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    return Object.hashAll([l$code, l$message, l$success, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$DisconnectImportSource$backup$disconnectImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$DisconnectImportSource$backup$disconnectImportSource
    on Mutation$DisconnectImportSource$backup$disconnectImportSource {
  CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<
    Mutation$DisconnectImportSource$backup$disconnectImportSource
  >
  get copyWith =>
      CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<
  TRes
> {
  factory CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource(
    Mutation$DisconnectImportSource$backup$disconnectImportSource instance,
    TRes Function(Mutation$DisconnectImportSource$backup$disconnectImportSource)
    then,
  ) = _CopyWithImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource;

  factory CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource;

  TRes call({int? code, String? message, bool? success, String? $__typename});
}

class _CopyWithImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource<
  TRes
>
    implements
        CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<
          TRes
        > {
  _CopyWithImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource(
    this._instance,
    this._then,
  );

  final Mutation$DisconnectImportSource$backup$disconnectImportSource _instance;

  final TRes Function(
    Mutation$DisconnectImportSource$backup$disconnectImportSource,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$DisconnectImportSource$backup$disconnectImportSource(
      code: code == _undefined || code == null ? _instance.code : (code as int),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource<
  TRes
>
    implements
        CopyWith$Mutation$DisconnectImportSource$backup$disconnectImportSource<
          TRes
        > {
  _CopyWithStubImpl$Mutation$DisconnectImportSource$backup$disconnectImportSource(
    this._res,
  );

  TRes _res;

  call({int? code, String? message, bool? success, String? $__typename}) =>
      _res;
}

class Variables$Mutation$RestoreFromImportSource {
  factory Variables$Mutation$RestoreFromImportSource({
    required Input$ImportRestoreInput plan,
  }) => Variables$Mutation$RestoreFromImportSource._({r'plan': plan});

  Variables$Mutation$RestoreFromImportSource._(this._$data);

  factory Variables$Mutation$RestoreFromImportSource.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$plan = data['plan'];
    result$data['plan'] = Input$ImportRestoreInput.fromJson(
      (l$plan as Map<String, dynamic>),
    );
    return Variables$Mutation$RestoreFromImportSource._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$ImportRestoreInput get plan =>
      (_$data['plan'] as Input$ImportRestoreInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$plan = plan;
    result$data['plan'] = l$plan.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$RestoreFromImportSource<
    Variables$Mutation$RestoreFromImportSource
  >
  get copyWith =>
      CopyWith$Variables$Mutation$RestoreFromImportSource(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$RestoreFromImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$plan = plan;
    final lOther$plan = other.plan;
    if (l$plan != lOther$plan) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$plan = plan;
    return Object.hashAll([l$plan]);
  }
}

abstract class CopyWith$Variables$Mutation$RestoreFromImportSource<TRes> {
  factory CopyWith$Variables$Mutation$RestoreFromImportSource(
    Variables$Mutation$RestoreFromImportSource instance,
    TRes Function(Variables$Mutation$RestoreFromImportSource) then,
  ) = _CopyWithImpl$Variables$Mutation$RestoreFromImportSource;

  factory CopyWith$Variables$Mutation$RestoreFromImportSource.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$RestoreFromImportSource;

  TRes call({Input$ImportRestoreInput? plan});
}

class _CopyWithImpl$Variables$Mutation$RestoreFromImportSource<TRes>
    implements CopyWith$Variables$Mutation$RestoreFromImportSource<TRes> {
  _CopyWithImpl$Variables$Mutation$RestoreFromImportSource(
    this._instance,
    this._then,
  );

  final Variables$Mutation$RestoreFromImportSource _instance;

  final TRes Function(Variables$Mutation$RestoreFromImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? plan = _undefined}) => _then(
    Variables$Mutation$RestoreFromImportSource._({
      ..._instance._$data,
      if (plan != _undefined && plan != null)
        'plan': (plan as Input$ImportRestoreInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$RestoreFromImportSource<TRes>
    implements CopyWith$Variables$Mutation$RestoreFromImportSource<TRes> {
  _CopyWithStubImpl$Variables$Mutation$RestoreFromImportSource(this._res);

  TRes _res;

  call({Input$ImportRestoreInput? plan}) => _res;
}

class Mutation$RestoreFromImportSource {
  Mutation$RestoreFromImportSource({
    required this.backup,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RestoreFromImportSource.fromJson(Map<String, dynamic> json) {
    final l$backup = json['backup'];
    final l$$__typename = json['__typename'];
    return Mutation$RestoreFromImportSource(
      backup: Mutation$RestoreFromImportSource$backup.fromJson(
        (l$backup as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$RestoreFromImportSource$backup backup;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$backup = backup;
    _resultData['backup'] = l$backup.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$backup = backup;
    final l$$__typename = $__typename;
    return Object.hashAll([l$backup, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RestoreFromImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$backup = backup;
    final lOther$backup = other.backup;
    if (l$backup != lOther$backup) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RestoreFromImportSource
    on Mutation$RestoreFromImportSource {
  CopyWith$Mutation$RestoreFromImportSource<Mutation$RestoreFromImportSource>
  get copyWith => CopyWith$Mutation$RestoreFromImportSource(this, (i) => i);
}

abstract class CopyWith$Mutation$RestoreFromImportSource<TRes> {
  factory CopyWith$Mutation$RestoreFromImportSource(
    Mutation$RestoreFromImportSource instance,
    TRes Function(Mutation$RestoreFromImportSource) then,
  ) = _CopyWithImpl$Mutation$RestoreFromImportSource;

  factory CopyWith$Mutation$RestoreFromImportSource.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RestoreFromImportSource;

  TRes call({
    Mutation$RestoreFromImportSource$backup? backup,
    String? $__typename,
  });
  CopyWith$Mutation$RestoreFromImportSource$backup<TRes> get backup;
}

class _CopyWithImpl$Mutation$RestoreFromImportSource<TRes>
    implements CopyWith$Mutation$RestoreFromImportSource<TRes> {
  _CopyWithImpl$Mutation$RestoreFromImportSource(this._instance, this._then);

  final Mutation$RestoreFromImportSource _instance;

  final TRes Function(Mutation$RestoreFromImportSource) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? backup = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$RestoreFromImportSource(
          backup: backup == _undefined || backup == null
              ? _instance.backup
              : (backup as Mutation$RestoreFromImportSource$backup),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Mutation$RestoreFromImportSource$backup<TRes> get backup {
    final local$backup = _instance.backup;
    return CopyWith$Mutation$RestoreFromImportSource$backup(
      local$backup,
      (e) => call(backup: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RestoreFromImportSource<TRes>
    implements CopyWith$Mutation$RestoreFromImportSource<TRes> {
  _CopyWithStubImpl$Mutation$RestoreFromImportSource(this._res);

  TRes _res;

  call({
    Mutation$RestoreFromImportSource$backup? backup,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RestoreFromImportSource$backup<TRes> get backup =>
      CopyWith$Mutation$RestoreFromImportSource$backup.stub(_res);
}

const documentNodeMutationRestoreFromImportSource = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RestoreFromImportSource'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'plan')),
          type: NamedTypeNode(
            name: NameNode(value: 'ImportRestoreInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'backup'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'restoreFromImportSource'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'plan'),
                      value: VariableNode(name: NameNode(value: 'plan')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'basicMutationReturnFields'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: 'job'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'basicApiJobsFields'),
                              directives: [],
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionbasicMutationReturnFields,
    fragmentDefinitionbasicApiJobsFields,
  ],
);
Mutation$RestoreFromImportSource _parserFn$Mutation$RestoreFromImportSource(
  Map<String, dynamic> data,
) => Mutation$RestoreFromImportSource.fromJson(data);
typedef OnMutationCompleted$Mutation$RestoreFromImportSource =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$RestoreFromImportSource?,
    );

class Options$Mutation$RestoreFromImportSource
    extends graphql.MutationOptions<Mutation$RestoreFromImportSource> {
  Options$Mutation$RestoreFromImportSource({
    String? operationName,
    required Variables$Mutation$RestoreFromImportSource variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RestoreFromImportSource? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RestoreFromImportSource? onCompleted,
    graphql.OnMutationUpdate<Mutation$RestoreFromImportSource>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$RestoreFromImportSource(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRestoreFromImportSource,
         parserFn: _parserFn$Mutation$RestoreFromImportSource,
       );

  final OnMutationCompleted$Mutation$RestoreFromImportSource?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RestoreFromImportSource
    extends graphql.WatchQueryOptions<Mutation$RestoreFromImportSource> {
  WatchOptions$Mutation$RestoreFromImportSource({
    String? operationName,
    required Variables$Mutation$RestoreFromImportSource variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RestoreFromImportSource? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeMutationRestoreFromImportSource,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RestoreFromImportSource,
       );
}

extension ClientExtension$Mutation$RestoreFromImportSource
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RestoreFromImportSource>>
  mutate$RestoreFromImportSource(
    Options$Mutation$RestoreFromImportSource options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$RestoreFromImportSource>
  watchMutation$RestoreFromImportSource(
    WatchOptions$Mutation$RestoreFromImportSource options,
  ) => this.watchMutation(options);
}

class Mutation$RestoreFromImportSource$backup {
  Mutation$RestoreFromImportSource$backup({
    required this.restoreFromImportSource,
    this.$__typename = 'BackupMutations',
  });

  factory Mutation$RestoreFromImportSource$backup.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$restoreFromImportSource = json['restoreFromImportSource'];
    final l$$__typename = json['__typename'];
    return Mutation$RestoreFromImportSource$backup(
      restoreFromImportSource:
          Mutation$RestoreFromImportSource$backup$restoreFromImportSource.fromJson(
            (l$restoreFromImportSource as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$RestoreFromImportSource$backup$restoreFromImportSource
  restoreFromImportSource;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$restoreFromImportSource = restoreFromImportSource;
    _resultData['restoreFromImportSource'] = l$restoreFromImportSource.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$restoreFromImportSource = restoreFromImportSource;
    final l$$__typename = $__typename;
    return Object.hashAll([l$restoreFromImportSource, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RestoreFromImportSource$backup ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$restoreFromImportSource = restoreFromImportSource;
    final lOther$restoreFromImportSource = other.restoreFromImportSource;
    if (l$restoreFromImportSource != lOther$restoreFromImportSource) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RestoreFromImportSource$backup
    on Mutation$RestoreFromImportSource$backup {
  CopyWith$Mutation$RestoreFromImportSource$backup<
    Mutation$RestoreFromImportSource$backup
  >
  get copyWith =>
      CopyWith$Mutation$RestoreFromImportSource$backup(this, (i) => i);
}

abstract class CopyWith$Mutation$RestoreFromImportSource$backup<TRes> {
  factory CopyWith$Mutation$RestoreFromImportSource$backup(
    Mutation$RestoreFromImportSource$backup instance,
    TRes Function(Mutation$RestoreFromImportSource$backup) then,
  ) = _CopyWithImpl$Mutation$RestoreFromImportSource$backup;

  factory CopyWith$Mutation$RestoreFromImportSource$backup.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup;

  TRes call({
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource?
    restoreFromImportSource,
    String? $__typename,
  });
  CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<TRes>
  get restoreFromImportSource;
}

class _CopyWithImpl$Mutation$RestoreFromImportSource$backup<TRes>
    implements CopyWith$Mutation$RestoreFromImportSource$backup<TRes> {
  _CopyWithImpl$Mutation$RestoreFromImportSource$backup(
    this._instance,
    this._then,
  );

  final Mutation$RestoreFromImportSource$backup _instance;

  final TRes Function(Mutation$RestoreFromImportSource$backup) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? restoreFromImportSource = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RestoreFromImportSource$backup(
      restoreFromImportSource:
          restoreFromImportSource == _undefined ||
              restoreFromImportSource == null
          ? _instance.restoreFromImportSource
          : (restoreFromImportSource
                as Mutation$RestoreFromImportSource$backup$restoreFromImportSource),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<TRes>
  get restoreFromImportSource {
    final local$restoreFromImportSource = _instance.restoreFromImportSource;
    return CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
      local$restoreFromImportSource,
      (e) => call(restoreFromImportSource: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup<TRes>
    implements CopyWith$Mutation$RestoreFromImportSource$backup<TRes> {
  _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup(this._res);

  TRes _res;

  call({
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource?
    restoreFromImportSource,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<TRes>
  get restoreFromImportSource =>
      CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource.stub(
        _res,
      );
}

class Mutation$RestoreFromImportSource$backup$restoreFromImportSource
    implements Fragment$basicMutationReturnFields$$GenericJobMutationReturn {
  Mutation$RestoreFromImportSource$backup$restoreFromImportSource({
    required this.code,
    required this.message,
    required this.success,
    this.$__typename = 'GenericJobMutationReturn',
    this.job,
  });

  factory Mutation$RestoreFromImportSource$backup$restoreFromImportSource.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$code = json['code'];
    final l$message = json['message'];
    final l$success = json['success'];
    final l$$__typename = json['__typename'];
    final l$job = json['job'];
    return Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
      code: (l$code as int),
      message: (l$message as String),
      success: (l$success as bool),
      $__typename: (l$$__typename as String),
      job: l$job == null
          ? null
          : Fragment$basicApiJobsFields.fromJson(
              (l$job as Map<String, dynamic>),
            ),
    );
  }

  final int code;

  final String message;

  final bool success;

  final String $__typename;

  final Fragment$basicApiJobsFields? job;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] = l$code;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$success = success;
    _resultData['success'] = l$success;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    final l$job = job;
    _resultData['job'] = l$job?.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$code = code;
    final l$message = message;
    final l$success = success;
    final l$$__typename = $__typename;
    final l$job = job;
    return Object.hashAll([l$code, l$message, l$success, l$$__typename, l$job]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$RestoreFromImportSource$backup$restoreFromImportSource ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    final l$job = job;
    final lOther$job = other.job;
    if (l$job != lOther$job) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RestoreFromImportSource$backup$restoreFromImportSource
    on Mutation$RestoreFromImportSource$backup$restoreFromImportSource {
  CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource
  >
  get copyWith =>
      CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
  TRes
> {
  factory CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource instance,
    TRes Function(
      Mutation$RestoreFromImportSource$backup$restoreFromImportSource,
    )
    then,
  ) = _CopyWithImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource;

  factory CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource;

  TRes call({
    int? code,
    String? message,
    bool? success,
    String? $__typename,
    Fragment$basicApiJobsFields? job,
  });
  CopyWith$Fragment$basicApiJobsFields<TRes> get job;
}

class _CopyWithImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
  TRes
>
    implements
        CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
          TRes
        > {
  _CopyWithImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
    this._instance,
    this._then,
  );

  final Mutation$RestoreFromImportSource$backup$restoreFromImportSource
  _instance;

  final TRes Function(
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? message = _undefined,
    Object? success = _undefined,
    Object? $__typename = _undefined,
    Object? job = _undefined,
  }) => _then(
    Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
      code: code == _undefined || code == null ? _instance.code : (code as int),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
      job: job == _undefined
          ? _instance.job
          : (job as Fragment$basicApiJobsFields?),
    ),
  );

  CopyWith$Fragment$basicApiJobsFields<TRes> get job {
    final local$job = _instance.job;
    return local$job == null
        ? CopyWith$Fragment$basicApiJobsFields.stub(_then(_instance))
        : CopyWith$Fragment$basicApiJobsFields(local$job, (e) => call(job: e));
  }
}

class _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
  TRes
>
    implements
        CopyWith$Mutation$RestoreFromImportSource$backup$restoreFromImportSource<
          TRes
        > {
  _CopyWithStubImpl$Mutation$RestoreFromImportSource$backup$restoreFromImportSource(
    this._res,
  );

  TRes _res;

  call({
    int? code,
    String? message,
    bool? success,
    String? $__typename,
    Fragment$basicApiJobsFields? job,
  }) => _res;

  CopyWith$Fragment$basicApiJobsFields<TRes> get job =>
      CopyWith$Fragment$basicApiJobsFields.stub(_res);
}
