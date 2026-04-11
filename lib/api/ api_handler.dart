import 'package:dio/dio.dart';

// ─── MODELS ──────────────────────────────────────────────────────────────────

class Station {
  final int stationId;
  final String stationName;
  final String location;

  Station({
    required this.stationId,
    required this.stationName,
    required this.location,
  });

  factory Station.fromJson(Map<String, dynamic> json) {
    return Station(
      stationId: json['stationId'],
      stationName: json['stationName'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() => {
    'stationId': stationId,
    'stationName': stationName,
    'location': location,
  };
}

// ─── API SERVICE ──────────────────────────────────────────────────────────────

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://trainbookingsysteam.runasp.net/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // ─── AUTH ────────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/Accounts/Login',
        data: {
          'email': email,
          'password': password,
        },
      );
      return {
        'success': true,
        'statusCode': response.statusCode,
        'data': response.data,
      };
    } on DioException catch (e) {
      return {
        'success': false,
        'statusCode': e.response?.statusCode,
        'message': _handleDioError(e),
        'data': e.response?.data,
      };
    } catch (e) {
      return {
        'success': false,
        'statusCode': null,
        'message': 'Unexpected error: ${e.toString()}',
        'data': null,
      };
    }
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final response = await _dio.post(
        '/Accounts/Register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );
      return {
        'success': true,
        'statusCode': response.statusCode,
        'data': response.data,
      };
    } on DioException catch (e) {
      return {
        'success': false,
        'statusCode': e.response?.statusCode,
        'message': _handleDioError(e),
        'data': e.response?.data,
      };
    } catch (e) {
      return {
        'success': false,
        'statusCode': null,
        'message': 'Unexpected error: ${e.toString()}',
        'data': null,
      };
    }
  }

  // ─── STATIONS ────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getAllStations() async {
    try {
      final response = await _dio.get('/Stations');

      final List<Station> stations = (response.data as List)
          .map((item) => Station.fromJson(item))
          .toList();

      return {
        'success': true,
        'statusCode': response.statusCode,
        'data': stations,
      };
    } on DioException catch (e) {
      return {
        'success': false,
        'statusCode': e.response?.statusCode,
        'message': _handleDioError(e),
        'data': null,
      };
    } catch (e) {
      return {
        'success': false,
        'statusCode': null,
        'message': 'Unexpected error: ${e.toString()}',
        'data': null,
      };
    }
  }

  // ─── ERROR HANDLER ───────────────────────────────────────────────────────

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet.';
      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond.';
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 400) return 'Invalid request. Check your inputs.';
        if (statusCode == 401) return 'Unauthorized. Please login again.';
        if (statusCode == 404) return 'Endpoint not found.';
        if (statusCode == 409) return 'Email already registered.';
        if (statusCode == 500) return 'Server error. Try again later.';
        return 'Unexpected error: $statusCode';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}