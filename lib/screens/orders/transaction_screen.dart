import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/models/transaction_modal.dart';
import 'package:sjdvs/screens/orders/components/transaction_title.dart';
import 'package:sjdvs/services/base_client.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class TranssctionScreen extends StatefulWidget {
  const TranssctionScreen({Key? key}) : super(key: key);

  @override
  _TranssctionScreenState createState() => _TranssctionScreenState();
}

class _TranssctionScreenState extends State<TranssctionScreen> {
  bool isLoading = true;
  TransactionModal? orderModel;
  BaseClient baseClient = BaseClient();

  Future<void> getOrderList() async {
    final apiResponse =
        await baseClient.get(true, Constants.baseUrl, Constants.transaction);
    orderModel = transactionModalFromJson(apiResponse);
    isLoading = false;
    setState(() {});
  }

  Future<void> _refreshOrders() async {
    setState(() {
      isLoading = true;
    });
    await getOrderList();
  }

  @override
  void initState() {
    super.initState();
    getOrderList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(AppLocalizations.of(context).translate('my_transactions')),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : orderModel!.data!.isEmpty
              ? Center(
                  child: Text(AppLocalizations.of(context)
                      .translate('no_orders_message')),
                )
              : RefreshIndicator(
                  onRefresh: _refreshOrders,
                  // Always allow refresh even if content is less than screen height
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: orderModel!.data!.length,
                          itemBuilder: (_, i) {
                            return TransactionTile(
                              orderNote: orderModel!.data![i].note.toString(),
                              paymentType: orderModel!.data![i].paymentType.toString(),
                              amount: orderModel!.data![i].amount.toString(),
                              transactionId: orderModel!.data![i].transactionId.toString(),
                            );
                          }),
                    ),
                  ),
                ),
    ));
  }
}
