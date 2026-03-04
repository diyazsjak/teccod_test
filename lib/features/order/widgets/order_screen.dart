import 'package:flutter/material.dart';

import '../controllers/order_controller.dart';
import '../repository/order_repository.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  late final OrderController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OrderController(OrderRepository());
  }

  @override
  Widget build(BuildContext context) {
    final serviceId = 1; // example service id

    return OrderControllerScope(
      controller: _controller,
      child: Scaffold(
        appBar: AppBar(title: Text('Create Order')),
        body: ValueListenableBuilder<OrderState>(
          valueListenable: _controller.state,
          builder: (context, state, _) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Spacer(),
                  if (state is OrderLoading)
                    Center(child: CircularProgressIndicator())
                  else if (state is OrderError)
                    Center(
                      child: Text(
                        state.message,
                        style: TextStyle(color: Colors.red, fontSize: 18),
                      ),
                    )
                  else if (state is OrderSuccess)
                    Center(
                      child: Text(
                        'Order successfully created',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  Spacer(),
                  FilledButton(
                    onPressed: state is OrderLoading
                        ? null
                        : () => _controller.submitOrder(serviceId),
                    child: Text(
                      state is OrderError ? 'Try Again' : 'Create Order',
                    ),
                  ),
                  SizedBox(height: 32),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
