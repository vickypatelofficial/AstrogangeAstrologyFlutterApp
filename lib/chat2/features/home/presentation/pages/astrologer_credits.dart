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

class AstrologerCreditsPage extends StatefulWidget {
  const AstrologerCreditsPage({super.key});

  @override
  State<AstrologerCreditsPage> createState() => _AstrologerCreditsPageState();
}

class _AstrologerCreditsPageState extends State<AstrologerCreditsPage> {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    initBox();
  }

  /// **Initialize User and Fetch Credits**
  Future<void> initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();
    await _fetchCredits();
  }

  /// **Reusable Function to Fetch Credits**
  Future<void> _fetchCredits() async {
    if (user.value != null) {
      BlocProvider.of<HomeCubit>(context)
          .getCreditList(user.value!.userId.toString());
    }
  }

  /// **Function to Refresh Credits**
  Future<void> _refreshCredits() async {
    await _fetchCredits();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
      if (state is HomeLoading) {
        return const Center(
          child: CircularProgressIndicator.adaptive(),
        );
      }
      if (state is CreditLoaded) {
        return RefreshIndicator(
          onRefresh: _refreshCredits,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  children: [
                    const Text("Total Earned: "),
                    Text("${Constants.rupee} ${state.creditEntity!.totalEarn}")
                  ],
                ),
              ),
              if (state.creditEntity!.creditDataEntity!.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(top: 10),
                      itemCount: state.creditEntity?.creditDataEntity?.length,
                      itemBuilder: ((context, index) {
                        return _creditCard(state, index);
                      })),
                ),
              if (state.creditEntity!.creditDataEntity!.isEmpty)
                Padding(
                  padding: EdgeInsets.only(top: Dimensions.screenHeight * 0.2),
                  child: const Center(
                    child: Text("No Credits Found"),
                  ),
                )
            ],
          ),
        );
      } else {
        return const Center(
          child: Text("No Credits Found"),
        );
      }
    });
  }

  /// **Reusable Widget for Credit Card**
  Widget _creditCard(CreditLoaded state, int index) {
    return Container(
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
            leading: Text(
              "Amount",
              style: CustomStyles.buttonTextStyle,
            ),
            trailing: Text(
                "${Constants.rupee}${state.creditEntity!.creditDataEntity![index]!.amount}"),
          ),
          ListTile(
            leading: Text(
              "Date",
              style: CustomStyles.buttonTextStyle,
            ),
            trailing: Text(DateFormat().format(DateTime.parse(
                state.creditEntity!.creditDataEntity![index]!
                    .date
                    .toString()))),
          ),
        ],
      ),
    );
  }
}
