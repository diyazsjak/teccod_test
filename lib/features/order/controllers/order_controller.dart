import 'package:flutter/widgets.dart';

import '../../../core/exceptions.dart';
import '../models/order.dart';
import '../repository/order_repository.dart';

class OrderControllerScope extends InheritedWidget {
  final OrderController controller;

  const OrderControllerScope({
    super.key,
    required this.controller,
    required super.child,
  });

  static OrderController of(BuildContext context) {
    return context
        .getInheritedWidgetOfExactType<OrderControllerScope>()!
        .controller;
  }

  @override
  bool updateShouldNotify(OrderControllerScope old) => true;
}

sealed class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderSuccess extends OrderState {
  final Order order;

  OrderSuccess(this.order);
}

class OrderError extends OrderState {
  final String message;

  OrderError(this.message);
}

class OrderController {
  final OrderRepository _repository;

  OrderController(this._repository);

  final ValueNotifier<OrderState> state = ValueNotifier(OrderInitial());

  Future<void> submitOrder(int serviceId) async {
    state.value = OrderLoading();

    // take from user session
    final userId = 1;

    try {
      final order = await _repository.createOrder(
        userId: userId,
        serviceId: serviceId,
      );

      state.value = OrderSuccess(order);
    } on ApiException catch (e) {
      state.value = OrderError(e.message);
    }
  }
}
