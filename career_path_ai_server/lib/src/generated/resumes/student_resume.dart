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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class StudentResume
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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

  static final t = StudentResumeTable();

  static const db = StudentResumeRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudentResume]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static StudentResumeInclude include() {
    return StudentResumeInclude._();
  }

  static StudentResumeIncludeList includeList({
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    StudentResumeInclude? include,
  }) {
    return StudentResumeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class StudentResumeUpdateTable extends _is.UpdateTable<StudentResumeTable> {
  StudentResumeUpdateTable(super.table);

  _is.ColumnValue<String, String> authUserId(String value) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> address(String? value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> professionalSummary(String value) =>
      _is.ColumnValue(
        table.professionalSummary,
        value,
      );

  _is.ColumnValue<String, String> tenthSchool(String? value) => _is.ColumnValue(
    table.tenthSchool,
    value,
  );

  _is.ColumnValue<String, String> tenthBoard(String? value) => _is.ColumnValue(
    table.tenthBoard,
    value,
  );

  _is.ColumnValue<String, String> tenthYear(String? value) => _is.ColumnValue(
    table.tenthYear,
    value,
  );

  _is.ColumnValue<String, String> tenthPercentage(String? value) =>
      _is.ColumnValue(
        table.tenthPercentage,
        value,
      );

  _is.ColumnValue<String, String> intermediateCollege(String? value) =>
      _is.ColumnValue(
        table.intermediateCollege,
        value,
      );

  _is.ColumnValue<String, String> intermediateGroup(String? value) =>
      _is.ColumnValue(
        table.intermediateGroup,
        value,
      );

  _is.ColumnValue<String, String> intermediateBoard(String? value) =>
      _is.ColumnValue(
        table.intermediateBoard,
        value,
      );

  _is.ColumnValue<String, String> intermediateYear(String? value) =>
      _is.ColumnValue(
        table.intermediateYear,
        value,
      );

  _is.ColumnValue<String, String> intermediatePercentage(String? value) =>
      _is.ColumnValue(
        table.intermediatePercentage,
        value,
      );

  _is.ColumnValue<String, String> btechCollege(String? value) =>
      _is.ColumnValue(
        table.btechCollege,
        value,
      );

  _is.ColumnValue<String, String> btechUniversity(String? value) =>
      _is.ColumnValue(
        table.btechUniversity,
        value,
      );

  _is.ColumnValue<String, String> btechBranch(String? value) => _is.ColumnValue(
    table.btechBranch,
    value,
  );

  _is.ColumnValue<String, String> btechYear(String? value) => _is.ColumnValue(
    table.btechYear,
    value,
  );

  _is.ColumnValue<String, String> btechCgpa(String? value) => _is.ColumnValue(
    table.btechCgpa,
    value,
  );

  _is.ColumnValue<String, String> education(String value) => _is.ColumnValue(
    table.education,
    value,
  );

  _is.ColumnValue<String, String> skills(String value) => _is.ColumnValue(
    table.skills,
    value,
  );

  _is.ColumnValue<String, String> projects(String value) => _is.ColumnValue(
    table.projects,
    value,
  );

  _is.ColumnValue<String, String> experience(String value) => _is.ColumnValue(
    table.experience,
    value,
  );

  _is.ColumnValue<String, String> certifications(String value) =>
      _is.ColumnValue(
        table.certifications,
        value,
      );

  _is.ColumnValue<String, String> links(String value) => _is.ColumnValue(
    table.links,
    value,
  );

  _is.ColumnValue<String, String> languages(String? value) => _is.ColumnValue(
    table.languages,
    value,
  );

  _is.ColumnValue<String, String> hobbies(String? value) => _is.ColumnValue(
    table.hobbies,
    value,
  );

  _is.ColumnValue<String, String> achievements(String? value) =>
      _is.ColumnValue(
        table.achievements,
        value,
      );
}

class StudentResumeTable extends _is.Table<int?> {
  StudentResumeTable({super.tableRelation})
    : super(tableName: 'student_resume') {
    updateTable = StudentResumeUpdateTable(this);
    authUserId = _is.ColumnString(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    professionalSummary = _is.ColumnString(
      'professionalSummary',
      this,
    );
    tenthSchool = _is.ColumnString(
      'tenthSchool',
      this,
    );
    tenthBoard = _is.ColumnString(
      'tenthBoard',
      this,
    );
    tenthYear = _is.ColumnString(
      'tenthYear',
      this,
    );
    tenthPercentage = _is.ColumnString(
      'tenthPercentage',
      this,
    );
    intermediateCollege = _is.ColumnString(
      'intermediateCollege',
      this,
    );
    intermediateGroup = _is.ColumnString(
      'intermediateGroup',
      this,
    );
    intermediateBoard = _is.ColumnString(
      'intermediateBoard',
      this,
    );
    intermediateYear = _is.ColumnString(
      'intermediateYear',
      this,
    );
    intermediatePercentage = _is.ColumnString(
      'intermediatePercentage',
      this,
    );
    btechCollege = _is.ColumnString(
      'btechCollege',
      this,
    );
    btechUniversity = _is.ColumnString(
      'btechUniversity',
      this,
    );
    btechBranch = _is.ColumnString(
      'btechBranch',
      this,
    );
    btechYear = _is.ColumnString(
      'btechYear',
      this,
    );
    btechCgpa = _is.ColumnString(
      'btechCgpa',
      this,
    );
    education = _is.ColumnString(
      'education',
      this,
    );
    skills = _is.ColumnString(
      'skills',
      this,
    );
    projects = _is.ColumnString(
      'projects',
      this,
    );
    experience = _is.ColumnString(
      'experience',
      this,
    );
    certifications = _is.ColumnString(
      'certifications',
      this,
    );
    links = _is.ColumnString(
      'links',
      this,
    );
    languages = _is.ColumnString(
      'languages',
      this,
    );
    hobbies = _is.ColumnString(
      'hobbies',
      this,
    );
    achievements = _is.ColumnString(
      'achievements',
      this,
    );
  }

  late final StudentResumeUpdateTable updateTable;

  late final _is.ColumnString authUserId;

  late final _is.ColumnString fullName;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnString location;

  late final _is.ColumnString address;

  late final _is.ColumnString professionalSummary;

  late final _is.ColumnString tenthSchool;

  late final _is.ColumnString tenthBoard;

  late final _is.ColumnString tenthYear;

  late final _is.ColumnString tenthPercentage;

  late final _is.ColumnString intermediateCollege;

  late final _is.ColumnString intermediateGroup;

  late final _is.ColumnString intermediateBoard;

  late final _is.ColumnString intermediateYear;

  late final _is.ColumnString intermediatePercentage;

  late final _is.ColumnString btechCollege;

  late final _is.ColumnString btechUniversity;

  late final _is.ColumnString btechBranch;

  late final _is.ColumnString btechYear;

  late final _is.ColumnString btechCgpa;

  late final _is.ColumnString education;

  late final _is.ColumnString skills;

  late final _is.ColumnString projects;

  late final _is.ColumnString experience;

  late final _is.ColumnString certifications;

  late final _is.ColumnString links;

  late final _is.ColumnString languages;

  late final _is.ColumnString hobbies;

  late final _is.ColumnString achievements;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    email,
    phone,
    location,
    address,
    professionalSummary,
    tenthSchool,
    tenthBoard,
    tenthYear,
    tenthPercentage,
    intermediateCollege,
    intermediateGroup,
    intermediateBoard,
    intermediateYear,
    intermediatePercentage,
    btechCollege,
    btechUniversity,
    btechBranch,
    btechYear,
    btechCgpa,
    education,
    skills,
    projects,
    experience,
    certifications,
    links,
    languages,
    hobbies,
    achievements,
  ];
}

class StudentResumeInclude extends _is.IncludeObject {
  StudentResumeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudentResume.t;
}

class StudentResumeIncludeList extends _is.IncludeList {
  StudentResumeIncludeList._({
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentResume.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudentResume.t;
}

class StudentResumeRepository {
  const StudentResumeRepository._();

  /// Returns a list of [StudentResume]s matching the given query parameters.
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
  Future<List<StudentResume>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentResume>(
      where: where?.call(StudentResume.t),
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudentResume]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `StudentResume.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<StudentResume>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudentResume>(
      where: where?.call(StudentResume.t),
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudentResume] matching the given query parameters.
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
  Future<StudentResume?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    int? offset,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentResume>(
      where: where?.call(StudentResume.t),
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentResume] by its [id] or null if no such row exists.
  Future<StudentResume?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentResume>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentResume]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentResume]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> insert(
    _is.DatabaseSession session,
    List<StudentResume> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudentResume>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudentResume] and returns the inserted row.
  ///
  /// The returned [StudentResume] will have its `id` field set.
  Future<StudentResume> insertRow(
    _is.DatabaseSession session,
    StudentResume row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentResume>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudentResume]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [StudentResume]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> upsert(
    _is.DatabaseSession session,
    List<StudentResume> rows, {
    required _is.ColumnSelections<StudentResumeTable> conflictColumns,
    _is.ColumnSelections<StudentResumeTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentResumeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudentResume>(
      rows,
      conflictColumns: conflictColumns(StudentResume.t),
      updateColumns: updateColumns?.call(StudentResume.t),
      updateWhere: updateWhere?.call(StudentResume.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudentResume] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [StudentResume] will have its `id` field set.
  Future<StudentResume?> upsertRow(
    _is.DatabaseSession session,
    StudentResume row, {
    required _is.ColumnSelections<StudentResumeTable> conflictColumns,
    _is.ColumnSelections<StudentResumeTable>? updateColumns,
    _is.WhereExpressionBuilder<StudentResumeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudentResume>(
      row,
      conflictColumns: conflictColumns(StudentResume.t),
      updateColumns: updateColumns?.call(StudentResume.t),
      updateWhere: updateWhere?.call(StudentResume.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudentResume]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> update(
    _is.DatabaseSession session,
    List<StudentResume> rows, {
    _is.ColumnSelections<StudentResumeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudentResume>(
      rows,
      columns: columns?.call(StudentResume.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudentResume]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentResume> updateRow(
    _is.DatabaseSession session,
    StudentResume row, {
    _is.ColumnSelections<StudentResumeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentResume>(
      row,
      columns: columns?.call(StudentResume.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentResume] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentResume?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudentResumeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentResume>(
      id,
      columnValues: columnValues(StudentResume.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentResume]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudentResumeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudentResumeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudentResume>(
      columnValues: columnValues(StudentResume.t.updateTable),
      where: where(StudentResume.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudentResume]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> delete(
    _is.DatabaseSession session,
    List<StudentResume> rows, {
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudentResume>(
      rows,
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudentResume].
  Future<StudentResume> deleteRow(
    _is.DatabaseSession session,
    StudentResume row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentResume>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudentResume>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentResumeTable> where,
    _is.OrderByBuilder<StudentResumeTable>? orderBy,
    _is.OrderByListBuilder<StudentResumeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudentResume>(
      where: where(StudentResume.t),
      orderBy: orderBy?.call(StudentResume.t),
      orderByList: orderByList?.call(StudentResume.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudentResumeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudentResume>(
      where: where?.call(StudentResume.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentResume] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudentResumeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentResume>(
      where: where(StudentResume.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
