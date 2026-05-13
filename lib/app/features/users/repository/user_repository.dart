import 'dart:convert';
import 'dart:developer';
import 'package:assignment/app/core/const/api_const.dart';
import 'package:assignment/app/core/network/dio_client.dart';
import 'package:assignment/app/features/users/model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserRepository {
  final Dio dio;

  UserRepository(DioClient dioClient) : dio = dioClient.dio;

  Future<List<UserModel>> fetchUsers(int page) async {
    try {
      final response = await dio.get(
        ApiConstants.usersEndpoint,
        queryParameters: {
          'page': page,
          'per_page': ApiConstants.perPage,
        },
      );

      final List users = response.data['data'];
      log("response$users");
      final userList = users.map((e) => UserModel.fromJson(e)).toList();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('cached_users_page_$page', jsonEncode(users));

      return userList;
    } on DioException catch (e) {
      final prefs = await SharedPreferences.getInstance();
      final cachedData = prefs.getString('cached_users_page_$page');

      if (cachedData != null) {
        final List decoded = jsonDecode(cachedData);
        return decoded.map((e) => UserModel.fromJson(e)).toList();
      }

      print('hellloError $e');

      throw resolveDioError(e);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
