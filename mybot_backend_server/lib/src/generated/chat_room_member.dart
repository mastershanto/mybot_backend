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
import 'member_role.dart' as _i2;

abstract class ChatRoomMember
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ChatRoomMember._({
    this.id,
    required this.chatRoomId,
    required this.userId,
    required this.role,
    required this.joinedAt,
    this.leftAt,
  });

  factory ChatRoomMember({
    int? id,
    required int chatRoomId,
    required int userId,
    required _i2.MemberRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) = _ChatRoomMemberImpl;

  factory ChatRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatRoomMember(
      id: jsonSerialization['id'] as int?,
      chatRoomId: jsonSerialization['chatRoomId'] as int,
      userId: jsonSerialization['userId'] as int,
      role: _i2.MemberRole.fromJson((jsonSerialization['role'] as int)),
      joinedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
    );
  }

  static final t = ChatRoomMemberTable();

  static const db = ChatRoomMemberRepository._();

  @override
  int? id;

  int chatRoomId;

  int userId;

  _i2.MemberRole role;

  DateTime joinedAt;

  DateTime? leftAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChatRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ChatRoomMember copyWith({
    int? id,
    int? chatRoomId,
    int? userId,
    _i2.MemberRole? role,
    DateTime? joinedAt,
    DateTime? leftAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'chatRoomId': chatRoomId,
      'userId': userId,
      'role': role.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'chatRoomId': chatRoomId,
      'userId': userId,
      'role': role.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  static ChatRoomMemberInclude include() {
    return ChatRoomMemberInclude._();
  }

  static ChatRoomMemberIncludeList includeList({
    _i1.WhereExpressionBuilder<ChatRoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ChatRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomMemberTable>? orderByList,
    ChatRoomMemberInclude? include,
  }) {
    return ChatRoomMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChatRoomMember.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ChatRoomMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatRoomMemberImpl extends ChatRoomMember {
  _ChatRoomMemberImpl({
    int? id,
    required int chatRoomId,
    required int userId,
    required _i2.MemberRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) : super._(
          id: id,
          chatRoomId: chatRoomId,
          userId: userId,
          role: role,
          joinedAt: joinedAt,
          leftAt: leftAt,
        );

  /// Returns a shallow copy of this [ChatRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ChatRoomMember copyWith({
    Object? id = _Undefined,
    int? chatRoomId,
    int? userId,
    _i2.MemberRole? role,
    DateTime? joinedAt,
    Object? leftAt = _Undefined,
  }) {
    return ChatRoomMember(
      id: id is int? ? id : this.id,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is DateTime? ? leftAt : this.leftAt,
    );
  }
}

class ChatRoomMemberTable extends _i1.Table<int?> {
  ChatRoomMemberTable({super.tableRelation})
      : super(tableName: 'chat_room_members') {
    chatRoomId = _i1.ColumnInt(
      'chatRoomId',
      this,
    );
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byIndex,
    );
    joinedAt = _i1.ColumnDateTime(
      'joinedAt',
      this,
    );
    leftAt = _i1.ColumnDateTime(
      'leftAt',
      this,
    );
  }

  late final _i1.ColumnInt chatRoomId;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnEnum<_i2.MemberRole> role;

  late final _i1.ColumnDateTime joinedAt;

  late final _i1.ColumnDateTime leftAt;

  @override
  List<_i1.Column> get columns => [
        id,
        chatRoomId,
        userId,
        role,
        joinedAt,
        leftAt,
      ];
}

class ChatRoomMemberInclude extends _i1.IncludeObject {
  ChatRoomMemberInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ChatRoomMember.t;
}

class ChatRoomMemberIncludeList extends _i1.IncludeList {
  ChatRoomMemberIncludeList._({
    _i1.WhereExpressionBuilder<ChatRoomMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChatRoomMember.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ChatRoomMember.t;
}

class ChatRoomMemberRepository {
  const ChatRoomMemberRepository._();

  /// Returns a list of [ChatRoomMember]s matching the given query parameters.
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
  Future<List<ChatRoomMember>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ChatRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ChatRoomMember>(
      where: where?.call(ChatRoomMember.t),
      orderBy: orderBy?.call(ChatRoomMember.t),
      orderByList: orderByList?.call(ChatRoomMember.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ChatRoomMember] matching the given query parameters.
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
  Future<ChatRoomMember?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomMemberTable>? where,
    int? offset,
    _i1.OrderByBuilder<ChatRoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ChatRoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ChatRoomMember>(
      where: where?.call(ChatRoomMember.t),
      orderBy: orderBy?.call(ChatRoomMember.t),
      orderByList: orderByList?.call(ChatRoomMember.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ChatRoomMember] by its [id] or null if no such row exists.
  Future<ChatRoomMember?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ChatRoomMember>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ChatRoomMember]s in the list and returns the inserted rows.
  ///
  /// The returned [ChatRoomMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ChatRoomMember>> insert(
    _i1.Session session,
    List<ChatRoomMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ChatRoomMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ChatRoomMember] and returns the inserted row.
  ///
  /// The returned [ChatRoomMember] will have its `id` field set.
  Future<ChatRoomMember> insertRow(
    _i1.Session session,
    ChatRoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChatRoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ChatRoomMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ChatRoomMember>> update(
    _i1.Session session,
    List<ChatRoomMember> rows, {
    _i1.ColumnSelections<ChatRoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ChatRoomMember>(
      rows,
      columns: columns?.call(ChatRoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChatRoomMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChatRoomMember> updateRow(
    _i1.Session session,
    ChatRoomMember row, {
    _i1.ColumnSelections<ChatRoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChatRoomMember>(
      row,
      columns: columns?.call(ChatRoomMember.t),
      transaction: transaction,
    );
  }

  /// Deletes all [ChatRoomMember]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ChatRoomMember>> delete(
    _i1.Session session,
    List<ChatRoomMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ChatRoomMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ChatRoomMember].
  Future<ChatRoomMember> deleteRow(
    _i1.Session session,
    ChatRoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChatRoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ChatRoomMember>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ChatRoomMemberTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ChatRoomMember>(
      where: where(ChatRoomMember.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ChatRoomMemberTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ChatRoomMember>(
      where: where?.call(ChatRoomMember.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
