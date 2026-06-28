import 'package:sjdvs/chat2/config/utils/constants.dart';

import 'package:sjdvs/chat2/config/utils/enums.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageFilters extends StatefulWidget {
  const HomePageFilters({
    super.key,
  });

  @override
  State<HomePageFilters> createState() => _HomePageFiltersState();
}

class _HomePageFiltersState extends State<HomePageFilters> {
  List<Map> categories = [
    {"category": CategoryEnum.all, "icon": CupertinoIcons.star, "name": "All"},
    {
      "category": CategoryEnum.love,
      "icon": CupertinoIcons.heart,
      "name": "Love"
    },
    {
      "category": CategoryEnum.career,
      "icon": CupertinoIcons.briefcase,
      "name": "Career"
    },
    {
      "category": CategoryEnum.health,
      "icon": CupertinoIcons.checkmark_shield,
      "name": "Health"
    },
  ];
  ValueNotifier<CategoryEnum> selectedCategory =
      ValueNotifier(CategoryEnum.all);
  @override
  void dispose() {
    super.dispose();
    selectedCategory.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.only(
            top: 30.0,
            bottom: 6,
            left: MediaQuery.of(context).size.width * 6,
            right:  MediaQuery.of(context).size.width * 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...categories.map((e) => ValueListenableBuilder(
                valueListenable: selectedCategory,
                builder: (context, c, child) {
                  return InkWell(
                    onTap: () {
                      selectedCategory.value = e["category"];
                      BlocProvider.of<HomeCubit>(context).getAllAstrologers(
                          e["name"] != "All" ? e["name"] : "");
                    },
                    child: SizedBox(
                      height: 80,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: AspectRatio(
                          key: ValueKey(c),
                          aspectRatio: 1,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black12.withOpacity(0.05),
                                      blurRadius: 4,
                                      spreadRadius: 1)
                                ],
                                color: c == e["category"]
                                    ? Constants.darkAccent
                                    : Colors.white,
                                borderRadius: SmoothBorderRadius(
                                    cornerRadius: MediaQuery.of(context).size.height * 2,
                                    cornerSmoothing: 1)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  e["icon"],
                                  color: c == e["category"]
                                      ? Constants.primaryColor
                                      : null,
                                ),
                                addVerticalSpace(8),
                                Text(
                                  e["name"].toString(),
                                  style: CustomStyles.smallbuttonTextStyle
                                      .copyWith(
                                          color: c == e["category"]
                                              ? Constants.primaryColor
                                              : null),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }))
          ],
        ),
      ),
    );
  }
}
