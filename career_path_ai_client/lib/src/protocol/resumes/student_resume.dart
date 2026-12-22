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

abstract class StudentResume
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentResume._({
    this.id,
    required this.authUserId,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.location,
    this.address,
    required this.professionalSummary,
    this.tenthSchool,
    this.tenthBoard,
    this.tenthYear,
    this.tenthPercentage,
    this.intermediateCollege,
    this.intermediateGroup,
    this.intermediateBoard,
    this.intermediateYear,
    this.intermediatePercentage,
    this.btechCollege,
    this.btechUniversity,
    this.btechBranch,
    this.btechYear,
    this.btechCgpa,
    required this.education,
    required this.skills,
    required this.projects,
    required this.experience,
    required this.certifications,
    required this.links,
    this.languages,
    this.hobbies,
    this.achievements,
  });

  factory StudentResume({
    int? id,
    required String authUserId,
    required String fullName,
    required String email,
    required String phone,
    required String location,
    String? address,
    required String professionalSummary,
    String? tenthSchool,
    String? tenthBoard,
    String? tenthYear,
    String? tenthPercentage,
    String? intermediateCollege,
    String? intermediateGroup,
    String? intermediateBoard,
    String? intermediateYear,
    String? intermediatePercentage,
    String? btechCollege,
    String? btechUniversity,
    String? btechBranch,
    String? btechYear,
    String? btechCgpa,
    required String education,
    required String skills,
    required String projects,
    required String experience,
    required String certifications,
    required String links,
    String? languages,
    String? hobbies,
    String? achievements,
  }) = _StudentResumeImpl;

  factory StudentResume.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentResume(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      location: jsonSerialization['location'] as String,
      address: jsonSerialization['address'] as String?,
      professionalSummary: jsonSerialization['professionalSummary'] as String,
      tenthSchool: jsonSerialization['tenthSchool'] as String?,
      tenthBoard: jsonSerialization['tenthBoard'] as String?,
      tenthYear: jsonSerialization['tenthYear'] as String?,
      tenthPercentage: jsonSerialization['tenthPercentage'] as String?,
      intermediateCollege: jsonSerialization['intermediateCollege'] as String?,
      intermediateGroup: jsonSerialization['intermediateGroup'] as String?,
      intermediateBoard: jsonSerialization['intermediateBoard'] as String?,
      intermediateYear: jsonSerialization['intermediateYear'] as String?,
      intermediatePercentage:
          jsonSerialization['intermediatePercentage'] as String?,
      btechCollege: jsonSerialization['btechCollege'] as String?,
      btechUniversity: jsonSerialization['btechUniversity'] as String?,
      btechBranch: jsonSerialization['btechBranch'] as String?,
      btechYear: jsonSerialization['btechYear'] as String?,
      btechCgpa: jsonSerialization['btechCgpa'] as String?,
      education: jsonSerialization['education'] as String,
      skills: jsonSerialization['skills'] as String,
      projects: jsonSerialization['projects'] as String,
      experience: jsonSerialization['experience'] as String,
      certifications: jsonSerialization['certifications'] as String,
      links: jsonSerialization['links'] as String,
      languages: jsonSerialization['languages'] as String?,
      hobbies: jsonSerialization['hobbies'] as String?,
      achievements: jsonSerialization['achievements'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String authUserId;

  String fullName;

  String email;

  String phone;

  String location;

  String? address;

  String professionalSummary;

  String? tenthSchool;

  String? tenthBoard;

  String? tenthYear;

  String? tenthPercentage;

  String? intermediateCollege;

  String? intermediateGroup;

  String? intermediateBoard;

  String? intermediateYear;

  String? intermediatePercentage;

  String? btechCollege;

  String? btechUniversity;

  String? btechBranch;

  String? btechYear;

  String? btechCgpa;

  String education;

  String skills;

  String projects;

  String experience;

  String certifications;

  String links;

  String? languages;

  String? hobbies;

  String? achievements;

  /// Returns a shallow copy of this [StudentResume]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentResume copyWith({
    int? id,
    String? authUserId,
    String? fullName,
    String? email,
    String? phone,
    String? location,
    String? address,
    String? professionalSummary,
    String? tenthSchool,
    String? tenthBoard,
    String? tenthYear,
    String? tenthPercentage,
    String? intermediateCollege,
    String? intermediateGroup,
    String? intermediateBoard,
    String? intermediateYear,
    String? intermediatePercentage,
    String? btechCollege,
    String? btechUniversity,
    String? btechBranch,
    String? btechYear,
    String? btechCgpa,
    String? education,
    String? skills,
    String? projects,
    String? experience,
    String? certifications,
    String? links,
    String? languages,
    String? hobbies,
    String? achievements,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentResume',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'location': location,
      if (address != null) 'address': address,
      'professionalSummary': professionalSummary,
      if (tenthSchool != null) 'tenthSchool': tenthSchool,
      if (tenthBoard != null) 'tenthBoard': tenthBoard,
      if (tenthYear != null) 'tenthYear': tenthYear,
      if (tenthPercentage != null) 'tenthPercentage': tenthPercentage,
      if (intermediateCollege != null)
        'intermediateCollege': intermediateCollege,
      if (intermediateGroup != null) 'intermediateGroup': intermediateGroup,
      if (intermediateBoard != null) 'intermediateBoard': intermediateBoard,
      if (intermediateYear != null) 'intermediateYear': intermediateYear,
      if (intermediatePercentage != null)
        'intermediatePercentage': intermediatePercentage,
      if (btechCollege != null) 'btechCollege': btechCollege,
      if (btechUniversity != null) 'btechUniversity': btechUniversity,
      if (btechBranch != null) 'btechBranch': btechBranch,
      if (btechYear != null) 'btechYear': btechYear,
      if (btechCgpa != null) 'btechCgpa': btechCgpa,
      'education': education,
      'skills': skills,
      'projects': projects,
      'experience': experience,
      'certifications': certifications,
      'links': links,
      if (languages != null) 'languages': languages,
      if (hobbies != null) 'hobbies': hobbies,
      if (achievements != null) 'achievements': achievements,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentResume',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'location': location,
      if (address != null) 'address': address,
      'professionalSummary': professionalSummary,
      if (tenthSchool != null) 'tenthSchool': tenthSchool,
      if (tenthBoard != null) 'tenthBoard': tenthBoard,
      if (tenthYear != null) 'tenthYear': tenthYear,
      if (tenthPercentage != null) 'tenthPercentage': tenthPercentage,
      if (intermediateCollege != null)
        'intermediateCollege': intermediateCollege,
      if (intermediateGroup != null) 'intermediateGroup': intermediateGroup,
      if (intermediateBoard != null) 'intermediateBoard': intermediateBoard,
      if (intermediateYear != null) 'intermediateYear': intermediateYear,
      if (intermediatePercentage != null)
        'intermediatePercentage': intermediatePercentage,
      if (btechCollege != null) 'btechCollege': btechCollege,
      if (btechUniversity != null) 'btechUniversity': btechUniversity,
      if (btechBranch != null) 'btechBranch': btechBranch,
      if (btechYear != null) 'btechYear': btechYear,
      if (btechCgpa != null) 'btechCgpa': btechCgpa,
      'education': education,
      'skills': skills,
      'projects': projects,
      'experience': experience,
      'certifications': certifications,
      'links': links,
      if (languages != null) 'languages': languages,
      if (hobbies != null) 'hobbies': hobbies,
      if (achievements != null) 'achievements': achievements,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentResumeImpl extends StudentResume {
  _StudentResumeImpl({
    int? id,
    required String authUserId,
    required String fullName,
    required String email,
    required String phone,
    required String location,
    String? address,
    required String professionalSummary,
    String? tenthSchool,
    String? tenthBoard,
    String? tenthYear,
    String? tenthPercentage,
    String? intermediateCollege,
    String? intermediateGroup,
    String? intermediateBoard,
    String? intermediateYear,
    String? intermediatePercentage,
    String? btechCollege,
    String? btechUniversity,
    String? btechBranch,
    String? btechYear,
    String? btechCgpa,
    required String education,
    required String skills,
    required String projects,
    required String experience,
    required String certifications,
    required String links,
    String? languages,
    String? hobbies,
    String? achievements,
  }) : super._(
         id: id,
         authUserId: authUserId,
         fullName: fullName,
         email: email,
         phone: phone,
         location: location,
         address: address,
         professionalSummary: professionalSummary,
         tenthSchool: tenthSchool,
         tenthBoard: tenthBoard,
         tenthYear: tenthYear,
         tenthPercentage: tenthPercentage,
         intermediateCollege: intermediateCollege,
         intermediateGroup: intermediateGroup,
         intermediateBoard: intermediateBoard,
         intermediateYear: intermediateYear,
         intermediatePercentage: intermediatePercentage,
         btechCollege: btechCollege,
         btechUniversity: btechUniversity,
         btechBranch: btechBranch,
         btechYear: btechYear,
         btechCgpa: btechCgpa,
         education: education,
         skills: skills,
         projects: projects,
         experience: experience,
         certifications: certifications,
         links: links,
         languages: languages,
         hobbies: hobbies,
         achievements: achievements,
       );

  /// Returns a shallow copy of this [StudentResume]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentResume copyWith({
    Object? id = _Undefined,
    String? authUserId,
    String? fullName,
    String? email,
    String? phone,
    String? location,
    Object? address = _Undefined,
    String? professionalSummary,
    Object? tenthSchool = _Undefined,
    Object? tenthBoard = _Undefined,
    Object? tenthYear = _Undefined,
    Object? tenthPercentage = _Undefined,
    Object? intermediateCollege = _Undefined,
    Object? intermediateGroup = _Undefined,
    Object? intermediateBoard = _Undefined,
    Object? intermediateYear = _Undefined,
    Object? intermediatePercentage = _Undefined,
    Object? btechCollege = _Undefined,
    Object? btechUniversity = _Undefined,
    Object? btechBranch = _Undefined,
    Object? btechYear = _Undefined,
    Object? btechCgpa = _Undefined,
    String? education,
    String? skills,
    String? projects,
    String? experience,
    String? certifications,
    String? links,
    Object? languages = _Undefined,
    Object? hobbies = _Undefined,
    Object? achievements = _Undefined,
  }) {
    return StudentResume(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      address: address is String? ? address : this.address,
      professionalSummary: professionalSummary ?? this.professionalSummary,
      tenthSchool: tenthSchool is String? ? tenthSchool : this.tenthSchool,
      tenthBoard: tenthBoard is String? ? tenthBoard : this.tenthBoard,
      tenthYear: tenthYear is String? ? tenthYear : this.tenthYear,
      tenthPercentage: tenthPercentage is String?
          ? tenthPercentage
          : this.tenthPercentage,
      intermediateCollege: intermediateCollege is String?
          ? intermediateCollege
          : this.intermediateCollege,
      intermediateGroup: intermediateGroup is String?
          ? intermediateGroup
          : this.intermediateGroup,
      intermediateBoard: intermediateBoard is String?
          ? intermediateBoard
          : this.intermediateBoard,
      intermediateYear: intermediateYear is String?
          ? intermediateYear
          : this.intermediateYear,
      intermediatePercentage: intermediatePercentage is String?
          ? intermediatePercentage
          : this.intermediatePercentage,
      btechCollege: btechCollege is String? ? btechCollege : this.btechCollege,
      btechUniversity: btechUniversity is String?
          ? btechUniversity
          : this.btechUniversity,
      btechBranch: btechBranch is String? ? btechBranch : this.btechBranch,
      btechYear: btechYear is String? ? btechYear : this.btechYear,
      btechCgpa: btechCgpa is String? ? btechCgpa : this.btechCgpa,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      experience: experience ?? this.experience,
      certifications: certifications ?? this.certifications,
      links: links ?? this.links,
      languages: languages is String? ? languages : this.languages,
      hobbies: hobbies is String? ? hobbies : this.hobbies,
      achievements: achievements is String? ? achievements : this.achievements,
    );
  }
}
