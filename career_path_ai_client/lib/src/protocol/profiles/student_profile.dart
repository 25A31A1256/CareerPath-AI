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

abstract class StudentProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentProfile._({
    this.id,
    required this.authUserId,
    required this.fullName,
    required this.college,
    required this.branch,
    required this.studyYear,
    required this.skills,
    required this.interests,
  });

  factory StudentProfile({
    int? id,
    required String authUserId,
    required String fullName,
    required String college,
    required String branch,
    required String studyYear,
    required String skills,
    required String interests,
  }) = _StudentProfileImpl;

  factory StudentProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      fullName: jsonSerialization['fullName'] as String,
      college: jsonSerialization['college'] as String,
      branch: jsonSerialization['branch'] as String,
      studyYear: jsonSerialization['studyYear'] as String,
      skills: jsonSerialization['skills'] as String,
      interests: jsonSerialization['interests'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  String fullName;

  String college;

  String branch;

  String studyYear;

  String skills;

  String interests;

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfile copyWith({
    int? id,
    String? authUserId,
    String? fullName,
    String? college,
    String? branch,
    String? studyYear,
    String? skills,
    String? interests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'fullName': fullName,
      'college': college,
      'branch': branch,
      'studyYear': studyYear,
      'skills': skills,
      'interests': interests,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'fullName': fullName,
      'college': college,
      'branch': branch,
      'studyYear': studyYear,
      'skills': skills,
      'interests': interests,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    required String authUserId,
    required String fullName,
    required String college,
    required String branch,
    required String studyYear,
    required String skills,
    required String interests,
  }) : super._(
         id: id,
         authUserId: authUserId,
         fullName: fullName,
         college: college,
         branch: branch,
         studyYear: studyYear,
         skills: skills,
         interests: interests,
       );

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? fullName,
    String? college,
    String? branch,
    String? studyYear,
    String? skills,
    String? interests,
  }) {
    return StudentProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      fullName: fullName ?? this.fullName,
      college: college ?? this.college,
      branch: branch ?? this.branch,
      studyYear: studyYear ?? this.studyYear,
      skills: skills ?? this.skills,
      interests: interests ?? this.interests,
    );
  }
}
