import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

class TransactionTile extends StatelessWidget {
  final String amount;
  final String orderNote;
  final String paymentType;
  final String transactionId;

  const TransactionTile({
    Key? key,
    required this.amount,
    required this.paymentType,
    required this.transactionId,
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
                          // English: "Amount",
                          // Hindi: "रकम",
                          AppLocalizations.of(context).translate('amount'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          amount,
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
                          // English: "Order Note",
                          // Hindi: "आदेश नोट",
                          AppLocalizations.of(context).translate('order_note'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          orderNote,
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
                          // English: "Transaction Id",
                          // Hindi: "लेन-देन आईडी",
                          AppLocalizations.of(context).translate('transaction_id'),
                          style: AppTextStyle.subtitleStyle,
                        ),
                        Text(
                          transactionId,
                          style: AppTextStyle.bodyTextStyle,
                        ),
                      ],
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
