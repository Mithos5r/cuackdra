/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class PendingRegistration
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PendingRegistration._({
    this.id,
    required this.token,
    required this.accountRequestId,
    required this.email,
    required this.password,
    required this.name,
    required this.createdAt,
  });

  factory PendingRegistration({
    int? id,
    required String token,
    required _isc.UuidValue accountRequestId,
    required String email,
    required String password,
    required String name,
    required DateTime createdAt,
  }) = _PendingRegistrationImpl;

  factory PendingRegistration.fromJson(Map<String, dynamic> jsonSerialization) {
    return PendingRegistration(
      id: jsonSerialization['id'] as int?,
      token: jsonSerialization['token'] as String,
      accountRequestId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['accountRequestId'],
      ),
      email: jsonSerialization['email'] as String,
      password: jsonSerialization['password'] as String,
      name: jsonSerialization['name'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String token;

  _isc.UuidValue accountRequestId;

  String email;

  String password;

  String name;

  DateTime createdAt;

  /// Returns a shallow copy of this [PendingRegistration]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PendingRegistration copyWith({
    int? id,
    String? token,
    _isc.UuidValue? accountRequestId,
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PendingRegistration',
      if (id != null) 'id': id,
      'token': token,
      'accountRequestId': accountRequestId.toJson(),
      'email': email,
      'password': password,
      'name': name,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PendingRegistration',
      if (id != null) 'id': id,
      'token': token,
      'accountRequestId': accountRequestId.toJson(),
      'email': email,
      'password': password,
      'name': name,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PendingRegistrationImpl extends PendingRegistration {
  _PendingRegistrationImpl({
    int? id,
    required String token,
    required _isc.UuidValue accountRequestId,
    required String email,
    required String password,
    required String name,
    required DateTime createdAt,
  }) : super._(
         id: id,
         token: token,
         accountRequestId: accountRequestId,
         email: email,
         password: password,
         name: name,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PendingRegistration]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PendingRegistration copyWith({
    Object? id = _Undefined,
    String? token,
    _isc.UuidValue? accountRequestId,
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  }) {
    return PendingRegistration(
      id: id is int? ? id : this.id,
      token: token ?? this.token,
      accountRequestId: accountRequestId ?? this.accountRequestId,
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
