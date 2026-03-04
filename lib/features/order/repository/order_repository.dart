import 'dart:math';

import 'package:dio/dio.dart';

import '../../../core/dio_client.dart';
import '../../../core/exceptions.dart';
import '../models/order.dart';

class OrderRepository {
  final dio = DioClient().dio;

  Future<Order> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    // await Future.delayed(const Duration(seconds: 2));

    // return Random().nextBool()
    //     ? Order(orderId: 1, status: '', paymentUrl: '')
    //     : throw ApiException(
    //         message: 'Couldn\'t create order, try again later',
    //       );

    try {
      final response = await dio.post(
        'api/orders',
        data: {'user_id': userId, 'service_id': serviceId},
      );

      if (response.statusCode != 200) {
        throw ApiException(
          message:
              response.data['message'] ??
              'Couldn\'t create order, try again later',
          statusCode: response.statusCode,
        );
      }

      return Order.fromJson(response.data);
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
        case DioExceptionType.connectionTimeout:
          throw ApiException(message: 'No internet connection');
        default:
          throw ApiException(
            message: e.message ?? 'Unknown error',
            statusCode: null,
          );
      }
    }
  }
}
