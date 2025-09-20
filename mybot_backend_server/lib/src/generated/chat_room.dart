/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class ChatRoom
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ChatRoom._({
    this.id,
    required this.name,
    this.description,
    required this.createdBy,
    required this.createdAt,
    this.updatedAt,
    required this.isActive,
  });

  factory ChatRoom({
    int? id,
    required String name,
    String? description,
    required int createdBy,
    required DateTime createdAt,
    DateTime? updatedAt,
    required bool isActive,
  }) = _ChatRoomImpl;

  factory ChatRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatRoom(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      createdBy: jsonSerialization['createdBy'] as int,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      isActive: jsonSerialization['isActive'] as bool,
    );
  }

  static final t = ChatRoomTable();

  static const db = ChatRoomRepository._();

  @override
  int? id;

  String name;

  String? description;

  int createdBy;

  DateTime createdAt;

  DateTime? updatedAt;

  bool isActive;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChatRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ChatRoom copyWith({
    int? id,
    String? name,
    String? description,
    int? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'createdBy': createdBy,
      'createdAt': createdAt.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'createdBy': createdBy,
      'createdAt': createdAt.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
      'isActive': isActive,
    };
  }

  static ChatRoomInclude include() {
    return ChatRoomInclude._();
  }

  static ChatRoomIncludeList includeList({
    _i1.WhereExpressionBuilder<ChatRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ChatRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomTable>? orderByList,
    ChatRoomInclude? include,
  }) {
    return ChatRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChatRoom.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ChatRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatRoomImpl extends ChatRoom {
  _ChatRoomImpl({
    int? id,
    required String name,
    String? description,
    required int createdBy,
    required DateTime createdAt,
    DateTime? updatedAt,
    required bool isActive,
  }) : super._(
          id: id,
          name: name,
          description: description,
          createdBy: createdBy,
          createdAt: createdAt,
          updatedAt: updatedAt,
          isActive: isActive,
        );

  /// Returns a shallow copy of this [ChatRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ChatRoom copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    int? createdBy,
    DateTime? createdAt,
    Object? updatedAt = _Undefined,
    bool? isActive,
  }) {
    return ChatRoom(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

class ChatRoomTable extends _i1.Table<int?> {
  ChatRoomTable({super.tableRelation}) : super(tableName: 'chat_rooms') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    createdBy = _i1.ColumnInt(
      'createdBy',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
    );
  }

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnInt createdBy;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnBool isActive;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        description,
        createdBy,
        createdAt,
        updatedAt,
        isActive,
      ];
}

class ChatRoomInclude extends _i1.IncludeObject {
  ChatRoomInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ChatRoom.t;
}

class ChatRoomIncludeList extends _i1.IncludeList {
  ChatRoomIncludeList._({
    _i1.WhereExpressionBuilder<ChatRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChatRoom.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ChatRoom.t;
}

class ChatRoomRepository {
  const ChatRoomRepository._();

  /// Returns a list of [ChatRoom]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ChatRoom>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ChatRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ChatRoom>(
      where: where?.call(ChatRoom.t),
      orderBy: orderBy?.call(ChatRoom.t),
      orderByList: orderByList?.call(ChatRoom.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ChatRoom] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ChatRoom?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomTable>? where,
    int? offset,
    _i1.OrderByBuilder<ChatRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ChatRoom>(
      where: where?.call(ChatRoom.t),
      orderBy: orderBy?.call(ChatRoom.t),
      orderByList: orderByList?.call(ChatRoom.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ChatRoom] by its [id] or null if no such row exists.
  Future<ChatRoom?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ChatRoom>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ChatRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [ChatRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ChatRoom>> insert(
    _i1.Session session,
    List<ChatRoom> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ChatRoom>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ChatRoom] and returns the inserted row.
  ///
  /// The returned [ChatRoom] will have its `id` field set.
  Future<ChatRoom> insertRow(
    _i1.Session session,
    ChatRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChatRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ChatRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ChatRoom>> update(
    _i1.Session session,
    List<ChatRoom> rows, {
    _i1.ColumnSelections<ChatRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ChatRoom>(
      rows,
      columns: columns?.call(ChatRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChatRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChatRoom> updateRow(
    _i1.Session session,
    ChatRoom row, {
    _i1.ColumnSelections<ChatRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChatRoom>(
      row,
      columns: columns?.call(ChatRoom.t),
      transaction: transaction,
    );
  }

  /// Deletes all [ChatRoom]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ChatRoom>> delete(
    _i1.Session session,
    List<ChatRoom> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ChatRoom>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ChatRoom].
  Future<ChatRoom> deleteRow(
    _i1.Session session,
    ChatRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChatRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ChatRoom>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ChatRoomTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ChatRoom>(
      where: where(ChatRoom.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ChatRoom>(
      where: where?.call(ChatRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
