import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';

class OrderCard extends StatelessWidget {
  final String orderCode;
  final String orderDate;
  final String status;
  final String paymentStatus;
  final String paymentMethod;
  final String totalAmount;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String customerAddress;
  final String productTitle;
  final String productDescription;
  final int quantity;
  final String price;

  OrderCard({
    required this.orderCode,
    required this.orderDate,
    required this.status,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.totalAmount,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.customerAddress,
    required this.productTitle,
    required this.productDescription,
    required this.quantity,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppLocalizations.of(context).translate('order_code')}$orderCode',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 5),
            Text(
                '${AppLocalizations.of(context).translate('order_date')}$orderDate'),
            Text('${AppLocalizations.of(context).translate('status')}$status'),
            Text(
                '${AppLocalizations.of(context).translate('payment_status')}$paymentStatus ${AppLocalizations.of(context).translate('payment_method')}$paymentMethod)'),
            Text(
                '${AppLocalizations.of(context).translate('total_amount')}₹$totalAmount'),
            Divider(height: 20, thickness: 1),
            Text(
              AppLocalizations.of(context).translate('customer_info'),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
                '${AppLocalizations.of(context).translate('name')}$customerName'),
            Text(
                '${AppLocalizations.of(context).translate('email')}$customerEmail'),
            Text(
                '${AppLocalizations.of(context).translate('phone')}$customerPhone'),
            Text(
                '${AppLocalizations.of(context).translate('address')}$customerAddress'),
            Divider(height: 20, thickness: 1),
            Text(
              AppLocalizations.of(context).translate('order_details'),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
                '${AppLocalizations.of(context).translate('product')}$productTitle'),
            if (productDescription.isNotEmpty)
              Text(
                  '${AppLocalizations.of(context).translate('description')}$productDescription'),
            Text(
                '${AppLocalizations.of(context).translate('quantity')}$quantity'),
            Text('${AppLocalizations.of(context).translate('price')}₹$price'),
          ],
        ),
      ),
    );
  }
}
