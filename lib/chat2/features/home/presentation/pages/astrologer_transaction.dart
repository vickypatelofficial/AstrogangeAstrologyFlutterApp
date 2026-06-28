import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AstrologerTransactionsPage extends StatefulWidget {
  const AstrologerTransactionsPage({super.key});

  @override
  State<AstrologerTransactionsPage> createState() =>
      _AstrologerTransactionsPageState();
}

class _AstrologerTransactionsPageState
    extends State<AstrologerTransactionsPage> {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    initBox();
  }

  initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();
    if (user.value != null) {
      BlocProvider.of<HomeCubit>(context)
          .getTransactionList(user.value!.userId.toString());
    }
    setState(() {});
  }

  Future<void> _refresh() async {
    if (user.value != null) {
      BlocProvider.of<HomeCubit>(context)
          .getTransactionList(user.value!.userId.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
      if (state is HomeLoading) {
        return const Center(
          child: CircularProgressIndicator.adaptive(),
        );
      }

      if (state is TransactionLoaded) {
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView.builder(
              padding: const EdgeInsets.only(top: 10),
              itemCount: state.transactionEntity?.transactionData?.length,
              itemBuilder: ((context, index) {
                return Container(
                  padding: EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Constants.accentColor),
                      boxShadow: const [
                        BoxShadow(
                            color: Constants.bg,
                            blurRadius: 8,
                            spreadRadius: 2)
                      ],
                      borderRadius: SmoothBorderRadius(
                          cornerRadius: Dimensions.height5 * 4,
                          cornerSmoothing: 1)),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "Amount",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(
                            "${Constants.rupee}${state.transactionEntity!.transactionData![index].amount.toString()}"),
                      ),
                      ListTile(
                         contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "User Name",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(state
                            .transactionEntity!.transactionData![index].userName
                            .toString()),
                      ),
                        ListTile(
                         contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "Communication Type",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(state
                            .transactionEntity!.transactionData![index].title
                            .toString()),
                      ),
                      ListTile(
                         contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "Duration",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(
                            "${state.transactionEntity!.transactionData![index].time.toString()} seconds"),
                      ),
                      ListTile(
                         contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "Type",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(state
                            .transactionEntity!.transactionData![index].type
                            .toString()),
                      ),
                      ListTile(
                         contentPadding: EdgeInsets.symmetric(vertical: 0),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        leading: Text(
                          "Date",
                          style: CustomStyles.buttonTextStyle,
                        ),
                        trailing: Text(DateFormat().format(DateTime.parse(state
                            .transactionEntity!.transactionData![index].createdate
                            .toString()))),
                      ),
                    ],
                  ),
                );
              })),
        );
      } else {
        return const Center(
          child: Text("No Transactions"),
        );
      }
    });
  }
}
