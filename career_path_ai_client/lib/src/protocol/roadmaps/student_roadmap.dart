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

abstract class StudentRoadmap
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentRoadmap._({
    this.id,
    required this.authUserId,
    required this.targetCareer,
    required this.completedSteps,
    required this.updatedAt,
  });

  factory StudentRoadmap({
    int? id,
    required String authUserId,
    required String targetCareer,
    required String completedSteps,
    required DateTime updatedAt,
  }) = _StudentRoadmapImpl;

  factory StudentRoadmap.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentRoadmap(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      targetCareer: jsonSerialization['targetCareer'] as String,
      completedSteps: jsonSerialization['completedSteps'] as String,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  String targetCareer;

  String completedSteps;

  DateTime updatedAt;

  /// Returns a shallow copy of this [StudentRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentRoadmap copyWith({
    int? id,
    String? authUserId,
    String? targetCareer,
    String? completedSteps,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'targetCareer': targetCareer,
      'completedSteps': completedSteps,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentRoadmap',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'targetCareer': targetCareer,
      'completedSteps': completedSteps,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentRoadmapImpl extends StudentRoadmap {
  _StudentRoadmapImpl({
    int? id,
    required String authUserId,
    required String targetCareer,
    required String completedSteps,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         targetCareer: targetCareer,
         completedSteps: completedSteps,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentRoadmap]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentRoadmap copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? targetCareer,
    String? completedSteps,
    DateTime? updatedAt,
  }) {
    return StudentRoadmap(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      targetCareer: targetCareer ?? this.targetCareer,
      completedSteps: completedSteps ?? this.completedSteps,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
