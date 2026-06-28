import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class OrderTile extends StatelessWidget {
  final String productTitle;
  final String status;
  final String orderNote;
  final String paymentType;
  final String orderAmount;
  final String paymentStatus;
  final DateTime expectedDeleveryDate;

  const OrderTile({
    Key? key,
    required this.productTitle,
    required this.status,
    required this.expectedDeleveryDate,
    required this.paymentType,
    required this.paymentStatus,
    required this.orderAmount,
    required this.orderNote,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(color: AppColors.white),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          // English: "Order Code",
                          // Hindi: "आदेश कोड",
                          AppLocalizations.of(context).translate('order_code'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          productTitle,
                          style: AppTextStyle.bodyTextStyle,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          // English: "Payment Method",
                          // Hindi: "भुगतान का तरीका",
                          AppLocalizations.of(context).translate('payment_method'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          paymentType,
                          style: AppTextStyle.bodyTextStyle,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          // English: "Payment Status",
                          // Hindi: "भुगतान की स्थिति",
                          AppLocalizations.of(context).translate('payment_status'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          paymentStatus,
                          style: AppTextStyle.bodyTextStyle,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
