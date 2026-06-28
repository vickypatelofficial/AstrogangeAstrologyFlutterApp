
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_detail_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/astrologer_profile_widget.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/customtextfield.dart';



class SearchScreen extends StatefulWidget {
  static const String routeName = "search_screen";
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<HomeCubit>(context).searchAstrologers(query: "");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    EasyDebounce.cancelAll();
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Search Astrologer"),
      ),
      body: SafeArea(
        child: ListView(
          physics: const ClampingScrollPhysics(),
          children: [
            addVerticalSpace(20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
              child: CustomTextField(
                hint: "Search Astrologer",
                prefix: const Icon(Icons.search),
                onChanged: (p0) {
                  EasyDebounce.debounce(
                      'search', // <-- An ID for this particular debouncer
                      const Duration(
                          milliseconds: 500), // <-- The debounce duration
                      () => BlocProvider.of<HomeCubit>(context)
                          .searchAstrologers(query: p0) // <-- The target method
                      );
                },
              ),
            ),
            addVerticalSpace(20),
            BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
              if (state is SearchLoaded) {
                return state.searchedAstrologers!.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.searchedAstrologers!.isNotEmpty
                            ? state.searchedAstrologers?.length
                            : 1,
                        itemBuilder: (c, i) {
                          final astrologer = state.searchedAstrologers?[i];
                          return InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, AstrologerDetailPage.routeName,
                                  arguments: astrologer?.id);
                            },
                            child: AstrologerProfileWidget(
                                data: astrologer ?? AstrologerEntity()),
                          );
                        })
                    : SizedBox(
                        height: Dimensions.screenHeight * 0.4,
                        width: Dimensions.screenWidth,
                        child: const Center(child: Text("No Result Found!")));
              } else {
                return SizedBox(
                    height: Dimensions.screenHeight * 0.4,
                    width: Dimensions.screenWidth,
                    child: Center(child: buttonLoading()));
              }
            })
          ],
        ),
      ),
    ));
  }
}
