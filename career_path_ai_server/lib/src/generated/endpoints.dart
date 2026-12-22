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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../profiles/student_profile_endpoint.dart' as _i6f9thzt;
import '../resumes/student_resume_endpoint.dart' as _ioiwnj7x;
import '../roadmaps/student_roadmap_endpoint.dart' as _icjad4ou;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'studentProfile': _i6f9thzt.StudentProfileEndpoint()
        ..initialize(
          server,
          'studentProfile',
          null,
        ),
      'studentResume': _ioiwnj7x.StudentResumeEndpoint()
        ..initialize(
          server,
          'studentResume',
          null,
        ),
      'studentRoadmap': _icjad4ou.StudentRoadmapEndpoint()
        ..initialize(
          server,
          'studentRoadmap',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['studentProfile'] = _is.EndpointConnector(
      name: 'studentProfile',
      endpoint: endpoints['studentProfile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _i6f9thzt.StudentProfileEndpoint)
                      .getMyProfile(session),
        ),
        'saveMyProfile': _is.MethodConnector(
          name: 'saveMyProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'branch': _is.ParameterDescription(
              name: 'branch',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studyYear': _is.ParameterDescription(
              name: 'studyYear',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'skills': _is.ParameterDescription(
              name: 'skills',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'interests': _is.ParameterDescription(
              name: 'interests',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _i6f9thzt.StudentProfileEndpoint)
                      .saveMyProfile(
                        session,
                        params['fullName'],
                        params['college'],
                        params['branch'],
                        params['studyYear'],
                        params['skills'],
                        params['interests'],
                      ),
        ),
      },
    );
    connectors['studentResume'] = _is.EndpointConnector(
      name: 'studentResume',
      endpoint: endpoints['studentResume']!,
      methodConnectors: {
        'getMyResume': _is.MethodConnector(
          name: 'getMyResume',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentResume']
                          as _ioiwnj7x.StudentResumeEndpoint)
                      .getMyResume(session),
        ),
        'saveMyResume': _is.MethodConnector(
          name: 'saveMyResume',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'professionalSummary': _is.ParameterDescription(
              name: 'professionalSummary',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'education': _is.ParameterDescription(
              name: 'education',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'skills': _is.ParameterDescription(
              name: 'skills',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'projects': _is.ParameterDescription(
              name: 'projects',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'experience': _is.ParameterDescription(
              name: 'experience',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'certifications': _is.ParameterDescription(
              name: 'certifications',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'links': _is.ParameterDescription(
              name: 'links',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'address': _is.ParameterDescription(
              name: 'address',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'tenthSchool': _is.ParameterDescription(
              name: 'tenthSchool',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'tenthBoard': _is.ParameterDescription(
              name: 'tenthBoard',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'tenthYear': _is.ParameterDescription(
              name: 'tenthYear',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'tenthPercentage': _is.ParameterDescription(
              name: 'tenthPercentage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'intermediateCollege': _is.ParameterDescription(
              name: 'intermediateCollege',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'intermediateGroup': _is.ParameterDescription(
              name: 'intermediateGroup',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'intermediateBoard': _is.ParameterDescription(
              name: 'intermediateBoard',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'intermediateYear': _is.ParameterDescription(
              name: 'intermediateYear',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'intermediatePercentage': _is.ParameterDescription(
              name: 'intermediatePercentage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'btechCollege': _is.ParameterDescription(
              name: 'btechCollege',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'btechUniversity': _is.ParameterDescription(
              name: 'btechUniversity',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'btechBranch': _is.ParameterDescription(
              name: 'btechBranch',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'btechYear': _is.ParameterDescription(
              name: 'btechYear',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'btechCgpa': _is.ParameterDescription(
              name: 'btechCgpa',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'languages': _is.ParameterDescription(
              name: 'languages',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'hobbies': _is.ParameterDescription(
              name: 'hobbies',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'achievements': _is.ParameterDescription(
              name: 'achievements',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentResume']
                          as _ioiwnj7x.StudentResumeEndpoint)
                      .saveMyResume(
                        session,
                        params['fullName'],
                        params['email'],
                        params['phone'],
                        params['location'],
                        params['professionalSummary'],
                        params['education'],
                        params['skills'],
                        params['projects'],
                        params['experience'],
                        params['certifications'],
                        params['links'],
                        params['address'],
                        params['tenthSchool'],
                        params['tenthBoard'],
                        params['tenthYear'],
                        params['tenthPercentage'],
                        params['intermediateCollege'],
                        params['intermediateGroup'],
                        params['intermediateBoard'],
                        params['intermediateYear'],
                        params['intermediatePercentage'],
                        params['btechCollege'],
                        params['btechUniversity'],
                        params['btechBranch'],
                        params['btechYear'],
                        params['btechCgpa'],
                        params['languages'],
                        params['hobbies'],
                        params['achievements'],
                      ),
        ),
      },
    );
    connectors['studentRoadmap'] = _is.EndpointConnector(
      name: 'studentRoadmap',
      endpoint: endpoints['studentRoadmap']!,
      methodConnectors: {
        'getMyRoadmap': _is.MethodConnector(
          name: 'getMyRoadmap',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentRoadmap']
                          as _icjad4ou.StudentRoadmapEndpoint)
                      .getMyRoadmap(session),
        ),
        'saveMyRoadmap': _is.MethodConnector(
          name: 'saveMyRoadmap',
          params: {
            'targetCareer': _is.ParameterDescription(
              name: 'targetCareer',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'completedSteps': _is.ParameterDescription(
              name: 'completedSteps',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentRoadmap']
                          as _icjad4ou.StudentRoadmapEndpoint)
                      .saveMyRoadmap(
                        session,
                        params['targetCareer'],
                        params['completedSteps'],
                      ),
        ),
      },
    );
  }
}
