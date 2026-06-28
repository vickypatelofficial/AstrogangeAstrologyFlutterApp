import 'package:cached_network_image/cached_network_image.dart';
import 'package:sjdvs/chat2/config/utils/assets.dart';
import 'package:sjdvs/chat2/config/utils/constants.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/utils/enums.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/chat2/features/home/data/models/astro_categories_modal.dart'
    as cate;
import 'package:sjdvs/chat2/features/home/presentation/cubit/categories_qubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/categories_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_state.dart';
import 'package:sjdvs/utils/constents.dart' as cons;

import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/config/widgets/pull_header.dart';
import 'package:sjdvs/chat2/config/widgets/slider_drawer/helper/slider_app_bar.dart';
import 'package:sjdvs/chat2/config/widgets/slider_drawer/slider.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/astrologer_enitity.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_state.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_detail_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/search_astrologer.dart';
import 'package:sjdvs/chat2/features/home/presentation/widgets/astrologer_profile_widget.dart';


import 'package:sjdvs/chat2/features/notifications/admin_notification/notification_admin.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:pull_to_refresh_notification/pull_to_refresh_notification.dart';
import 'package:sjdvs/widgets/placholder.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static const String routeName = "home_page";
  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);
  static GlobalKey<SliderDrawerState> sliderDrawerKey =
      GlobalKey<SliderDrawerState>();
  String selectedSorter = "Relevance";

  String filtringSkill = '';
  String filtringLanguage = '';
  double minPrice = 0;
  double maxPrice = 100;
  double highPrice = 100;
  double lowPrice = 1;
  String selectedCat = "All";
  List<Map<String, dynamic>> categories = [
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

  List<AstrologerEntity?> astrologerList = [];
  List<AstrologerEntity?> filteredList = [];

  List<String> sorts = [
    "Relevance",
    "Experience (High to Low)",
    "Price (High to Low)",
    "Price (Low to High)",
    "Name (A-Z)"
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
    BlocProvider.of<HomeCubit>(context).getAllAstrologers("");

    BlocProvider.of<SkillsCubit>(context).getSkills();
    BlocProvider.of<LanguageCubit>(context).getLanguages();
    BlocProvider.of<CategoriesCubit>(context).getCategories();
    initBox();
    // NotificationHandler.notificationHn(context: context);
  }



  CategoryEnum? getCategoryEnumFromName(String name) {
    switch (name) {
      case "All":
        return CategoryEnum.all;
      case "Love":
        return CategoryEnum.love;
      case "Career":
        return CategoryEnum.career;
      case "Health":
        return CategoryEnum.health;
      default:
        return null;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
    user.dispose();
    _changeOnlineStatus(isOnline: false);
  }

  initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();
    if (!mounted) {
      return;
    }
    BlocProvider.of<BalanceCubit>(context)
        .getCurrentBalance(user.value?.userId ?? "");
    user.value = await user.value?.fetchMetaData();
    _changeOnlineStatus(isOnline: false);
  }

  _changeOnlineStatus({required bool isOnline}) async {
    final userCollection = FirebaseFirestore.instance.collection("users");
    final uid = user.value?.userMobileNo;
   
    String? token;
    try {
      token = await FirebaseMessaging.instance.getToken();
    } catch (e) {
     
    }
    UserEntity? newUser = user.value?.copyWithUpdatedMetadataField(
      "isOnline",
      isOnline,
    );
    UserEntity? newUser2 = newUser?.copyWithUpdatedMetadataField(
      "isTyping",
      false,
    );
    UserEntity? newUser3 = newUser2?.copyWithUpdatedMetadataField(
      "device_token",
      token,
    );
    userCollection.doc(uid).set(
        newUser != null ? newUser3!.toDocument() : user.value!.toDocument());
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SliderDrawer(
            sliderOpenSize: Dimensions.screenWidth * 0.8,
            key: sliderDrawerKey,
            appBar: appBar(),
            slider: const SizedBox(),
            child: SizedBox(
              height: Dimensions.screenHeight,
              child: PullToRefreshNotification(
                color: Colors.blue,
                onRefresh: () =>
                      Future<bool>.delayed(const Duration(seconds: 1), () {
                    BlocProvider.of<HomeCubit>(context).getAllAstrologers("");
                  BlocProvider.of<BalanceCubit>(context)
                      .getCurrentBalance(user.value?.userId ?? "");
                  _changeOnlineStatus(isOnline: false);
                  setState(() {});
                  return true;
                }),
                maxDragOffset: 100,
                child: Column(
                  children: [
                    PullToRefreshContainer(
                      (PullToRefreshScrollNotificationInfo? info) {
                        return PullToRefreshHeader(
                          info,
                        );
                      },
                    ),
                    Expanded(
                      child: ListView(
                        physics: const ClampingScrollPhysics(),
                        children: [
                          BlocBuilder<CategoriesCubit, CategoriesState>(
                            builder: (context, state) {
                              if (state is CategoriesLoaded) {
                                List<cate.Datum> categoriesWithAll = [
                                  cate.Datum(
                                      id: 0,
                                      name: 'All',
                                      icon:
                                          'https://i.pinimg.com/564x/3f/4c/ba/3f4cba6c3407770470699a63c28f2f47.jpg'),
                                  ...state.categories.data!
                                ];

                                final ValueNotifier<List<cate.Datum>>
                                    categoriesWithAllNotifier =
                                    ValueNotifier<List<cate.Datum>>(
                                        categoriesWithAll);
                                return ColoredBox(
                                  color: Colors.white,
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        top: 30.0,
                                        bottom: 6,
                                        left: Dimensions.width3 * 6,
                                        right: Dimensions.width3 * 6),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        // mainAxisAlignment:
                                        //     MainAxisAlignment.spaceAround,
                                        children: categoriesWithAll
                                            .asMap()
                                            .entries
                                            .map((e) => ValueListenableBuilder<
                                                    List<cate.Datum>>(
                                                valueListenable:
                                                    categoriesWithAllNotifier,
                                                builder: (context, c, child) {
                                                  return InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        selectedCat =
                                                            e.value.name!;
                                                      });
                                                     

                                                      BlocProvider.of<
                                                                  HomeCubit>(
                                                              context)
                                                          .getAllAstrologers(e
                                                                      .value
                                                                      .name ==
                                                                  "All"
                                                              ? ""
                                                              : "${e.value.id}");
                                                    },
                                                    child: SizedBox(
                                                      height: 90,
                                                      child: AnimatedSwitcher(
                                                        duration:
                                                            const Duration(
                                                                milliseconds:
                                                                    400),
                                                        child: AspectRatio(
                                                          key: ValueKey(c),
                                                          aspectRatio: 1,
                                                          child: Container(
                                                            margin:
                                                                EdgeInsets.all(
                                                                    2),
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(10),
                                                            decoration: BoxDecoration(
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                      color: Colors
                                                                          .black12
                                                                          .withOpacity(
                                                                              0.05),
                                                                      blurRadius:
                                                                          4,
                                                                      spreadRadius:
                                                                          1)
                                                                ],
                                                                color: selectedCat ==
                                                                        e
                                                                            .value
                                                                            .name!
                                                                    ? Constants
                                                                        .darkAccent
                                                                    : Colors
                                                                        .white,
                                                                borderRadius: SmoothBorderRadius(
                                                                    cornerRadius:
                                                                        Dimensions.height5 *
                                                                            2,
                                                                    cornerSmoothing:
                                                                        1)),
                                                            child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                CachedNetworkImage(
                                                                  color: selectedCat ==
                                                                          e.value
                                                                              .name!
                                                                      ? Constants
                                                                          .primaryColor
                                                                      : null,
                                                                  height: 30,
                                                                  width: 30,
                                                                  imageUrl: e.value
                                                                              .name ==
                                                                          "All"
                                                                      ? "${e.value.icon}"
                                                                      : "${cons.Constants.imageBaseUrl + e.value.icon!}",
                                                                  imageBuilder:
                                                                      (context,
                                                                              imageProvider) =>
                                                                          Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      image: DecorationImage(
                                                                          image:
                                                                              imageProvider,
                                                                          fit: BoxFit
                                                                              .contain),
                                                                    ),
                                                                  ),
                                                                  placeholder: (context,
                                                                          url) =>
                                                                      PlaceHolderWidget(),
                                                                  errorWidget: (context,
                                                                          url,
                                                                          error) =>
                                                                      PlaceHolderWidget(),
                                                                ),
                                                                addVerticalSpace(
                                                                    8),
                                                                Text(
                                                                  e.value.name
                                                                      .toString(),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: CustomStyles
                                                                      .smallbuttonTextStyle
                                                                      .copyWith(
                                                                          color: selectedCat == e.value.name!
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
                                            .toList(),
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                // Handle loading state or error state
                                return Container(
                                    height: 80,
                                    width: double.infinity,
                                    child: Center(
                                        child:
                                            CircularProgressIndicator())); // Or show an error message
                              }
                            },
                          ),
                          addVerticalSpace(10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              TextButton.icon(
                                  onPressed: () {
                                    filterBottomSheet(context);
                                  },
                                  icon: const Text("Filter"),
                                  label: const Icon(Icons.filter_alt_sharp)),
                              TextButton.icon(
                                  onPressed: () {
                                    sortBottomSheet(context).then((value) {});
                                  },
                                  icon: const Text("Sort"),
                                  label: const Icon(Icons.sort_outlined)),
                            ],
                          ),
                          BlocBuilder<HomeCubit, HomeState>(
                              builder: (context, state) {
                            if (state is HomeLoaded) {
                              astrologerList = state.astrologers ?? [];
                              astrologerList.sort((a, b) =>
                                  b!.isOnline!.compareTo(a!.isOnline!));
                              List<AstrologerEntity?> dataList = astrologerList;
                              if (filteredList.isNotEmpty) {
                                dataList = filteredList;
                              }
                              return ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount:
                                      dataList.isNotEmpty ? dataList.length : 1,
                                  itemBuilder: (context, index) {
                                    final data = dataList[index]!;
                                    return InkWell(
                                        onTap: () {
                                          Navigator.pushNamed(context,
                                              AstrologerDetailPage.routeName,
                                              arguments: "${data.id.toString()}");
                                        },
                                        child: AstrologerProfileWidget(
                                          data: data,
                                        ));
                                  });
                            }
                            return Center(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 100.0),
                              child: Image.asset(
                                Assets.loader,
                                height: 60,
                                width: 60,
                              ),
                            ));
                          })
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )));
  }

  Future<dynamic> sortBottomSheet(BuildContext context) {
    return showCupertinoModalBottomSheet(
        context: context,
        builder: (_) => Material(
              child: SafeArea(child: StatefulBuilder(builder: (context, set) {
                return ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  padding:
                      EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
                  shrinkWrap: true,
                  children: [
                    addVerticalSpace(20),
                    Text(
                      "Sort by",
                      style: CustomStyles.titleTextStyle,
                    ),
                    addVerticalSpace(20),
                    ListView.builder(
                        itemCount: sorts.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (c, i) {
                          return RadioListTile(
                              value: sorts[i],
                              groupValue: selectedSorter,
                              title: Text(
                                sorts[i],
                                style: CustomStyles.mediumBodyTextStyle,
                              ),
                              onChanged: (String? val) {
                                set(() {
                                  selectedSorter = val ?? "";
                                });
                              });
                        }),
                    addVerticalSpace(20),
                    GradientButton(
                        child: const Text("Apply Sorting"),
                        onPressed: () {
                          Navigator.pop(_);
                          if (filteredList.isEmpty) {
                            filteredList = astrologerList;
                          }
                          switch (selectedSorter) {
                            case "Relevance":
                              filteredList = astrologerList;

                              break;
                            case "Experience (High to Low)":
                              filteredList.sort(
                                (a, b) => int.parse(b!.experience!)
                                    .compareTo(int.parse(a!.experience!)),
                              );
                              break;
                            case "Price (High to Low)":
                              filteredList.sort(
                                (a, b) => int.parse(b!.chatPrice!)
                                    .compareTo(int.parse(a!.chatPrice!)),
                              );
                              break;
                            case "Price (Low to High)":
                              filteredList.sort(
                                (a, b) => int.parse(a!.chatPrice!)
                                    .compareTo(int.parse(b!.chatPrice!)),
                              );
                              break;
                            case "Name (A-Z)":
                              filteredList.sort(
                                (a, b) => a!.name!
                                    .trim()
                                    .toLowerCase()[0]
                                    .compareTo(
                                        b!.name!.trim().toLowerCase()[0]),
                              );
                              break;
                            default:
                          }
                          WidgetsBinding.instance
                              .addPostFrameCallback((timeStamp) {
                            setState(() {});
                          });
                        })
                  ],
                );
              })),
            ));
  }

  Future<dynamic> filterBottomSheet(BuildContext context) {
    return showCupertinoModalBottomSheet(
        context: context,
        builder: (_) => Material(
              child: SafeArea(
                  child: StatefulBuilder(builder: (context, setStateDialog) {
                return ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  padding:
                      EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
                  shrinkWrap: true,
                  children: [
                    addVerticalSpace(10),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Filters",
                          style: CustomStyles.titleTextStyle,
                        ),
                        TextButton(
                            onPressed: () {
                              setStateDialog(() {
                                filtringSkill = '';
                                filtringLanguage = '';
                                minPrice = 10;
                                maxPrice = 100;
                                highPrice = 95;
                                lowPrice = 15;
                              });
                            },
                            child: const Text("Reset All"))
                      ],
                    ),
                    addVerticalSpace(30),
                    Text(
                      "Skills",
                      style: CustomStyles.smallTitleTextStyle,
                    ),
                    addVerticalSpace(20),
                    BlocBuilder<SkillsCubit, SkillsState>(
                      builder: (context, state) {
                        if (state is SkillsLoaded) {
                          return Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: state.skills.data!
                                .map((e) => InkWell(
                                      onTap: () {
                                        setStateDialog(() {
                                          filtringSkill = e.name!;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 20),
                                        decoration: BoxDecoration(
                                          color: filtringSkill == e.name!
                                              ? Constants.accentColor
                                              : Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.1),
                                                blurRadius: 4),
                                          ],
                                          borderRadius: SmoothBorderRadius(
                                              cornerRadius:
                                                  Dimensions.height5 * 2,
                                              cornerSmoothing: 1),
                                        ),
                                        child: Text(e.name!),
                                      ),
                                    ))
                                .toList(),
                          );
                        } else {
                          return SizedBox(); // Return an empty widget or a placeholder
                        }
                      },
                    ),
                    addVerticalSpace(20),
                    Text(
                      "Languages",
                      style: CustomStyles.smallTitleTextStyle,
                    ),
                    addVerticalSpace(20),
                    BlocBuilder<LanguageCubit, LanguageState>(
                      builder: (context, state) {
                        if (state is LanguagesLoaded) {
                          return Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: state.languages.data!
                                .map((e) => InkWell(
                                      onTap: () {
                                        setStateDialog(() {
                                          filtringLanguage = e.languageName!;
                                        });
                                      },
                                      child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 20),
                                          decoration: BoxDecoration(
                                              color: filtringLanguage ==
                                                      e.languageName!
                                                  ? Constants.accentColor
                                                  : Colors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.1),
                                                    blurRadius: 4)
                                              ],
                                              borderRadius: SmoothBorderRadius(
                                                  cornerRadius:
                                                      Dimensions.height5 * 2,
                                                  cornerSmoothing: 1)),
                                          child: Text(e.languageName!)),
                                    ))
                                .toList(),
                          );
                        } else {
                          return SizedBox(); // Return an empty widget or a placeholder
                        }
                      },
                    ),
                    addVerticalSpace(20),
                    Text(
                      "Price per Minute",
                      style: CustomStyles.smallTitleTextStyle,
                    ),
                    addVerticalSpace(Dimensions.height5),
                    FlutterSlider(
                      rangeSlider: true,
                      tooltip: FlutterSliderTooltip(
                        leftPrefix: const Text(Constants.rupee),
                        rightPrefix: const Text(Constants.rupee),
                      ),
                      min: minPrice,
                      max: maxPrice,
                      values: [lowPrice, highPrice],
                      onDragCompleted: (handlerIndex, lowerValue, upperValue) {
                        setStateDialog(() {
                          lowPrice = lowerValue;
                          highPrice = upperValue;
                        });
                      },
                    ),
                    addHorizontalSpace(20),
                    GradientButton(
                        child: const Text("Apply Filter"),
                        onPressed: () {
                          Navigator.pop(_);
                          filteredList = astrologerList.where((element) {
                            return filtringSkill.isNotEmpty
                                ? element!.skills!.contains(filtringSkill)
                                : true && filtringLanguage.isNotEmpty
                                    ? element!.languages!
                                        .contains(filtringLanguage)
                                    : true &&
                                        double.parse(element!.callPrice!) >=
                                            lowPrice &&
                                        double.parse(element.callPrice!) <=
                                            highPrice &&
                                        double.parse(element.chatPrice!) >=
                                            lowPrice &&
                                        double.parse(element.chatPrice!) <=
                                            highPrice;
                          }).toList();
                          WidgetsBinding.instance
                              .addPostFrameCallback((timeStamp) {
                            setState(() {});
                          });
                        })
                  ],
                );
              })),
            )).then((value) {});
  }

  Widget appBar() {
    return SliderAppBar(
        appBarHeight: kToolbarHeight,
        appBarPadding: EdgeInsets.zero,
        title: const SizedBox.shrink(),
        drawerIcon: Padding(
          padding: EdgeInsets.only(left: Dimensions.width8 * 2),
          child: InkWell(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: ValueListenableBuilder<UserEntity?>(
                valueListenable: user,
                builder: (context, u, child) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.arrow_back),
                      addHorizontalSpace(10),
                      Text(
                        "Hello, ${u != null ? u.userName?.split(' ')[0] : 'user'}",
                        style: CustomStyles.titleTextStyle,
                      ),
                    ],
                  );
                }),
          ),
        ),
        trailing: Row(
          children: [
            IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, SearchScreen.routeName);
                },
                icon: const Icon(
                  Icons.search,
                )),
            IconButton(
                onPressed: () {
                  if (cons.Constants.box.read("access_token") == null) {
                    Navigator.pushNamedAndRemoveUntil(
                        context, LoginPage.routeName, (route) => false);
                  } else {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => NotificationScreenExa()));
                  }
                },
                icon: const Icon(
                  Icons.notifications,
                )),
            Container(
              margin: EdgeInsets.symmetric(
                  horizontal: Dimensions.width8 * 2,
                  vertical: Dimensions.height2),
              padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.width3 * 4,
                  vertical: Dimensions.height5),
              decoration: BoxDecoration(
                  color: Constants.darkAccent,
                  borderRadius: SmoothBorderRadius(
                      cornerRadius: Dimensions.height5 * 4,
                      cornerSmoothing: 1)),
              child: InkWell(
                onTap: () {
                  if (cons.Constants.box.read("access_token") == null) {
                    Navigator.pushNamedAndRemoveUntil(
                        context, LoginPage.routeName, (route) => false);
                  } else {
                    Navigator.pushNamed(context, PaymentScreen.routeName);
                  }
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Constants.primaryColor),
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          Constants.rupee,
                          style: CustomStyles.titleTextStyle
                              .copyWith(color: Colors.white),
                        )),
                    BlocListener<BalanceCubit, BalanceState>(
                      listener: (BuildContext context, state) async {
                        if (state is BalanceLoaded) {
                          UserEntity newUser = user.value!.copyWith(
                              walletBalace: state.balance.walletBalace,
                              userName: state.balance.userName,
                              profileImage: state.balance.profileImage);
                          await userBox.addUserEntity(newUser);
                        }
                      },
                      child: ValueListenableBuilder<Box<UserEntity>>(
                          valueListenable: userBox.getBox().listenable(),
                          builder: (context, u, child) {
                            WidgetsBinding.instance
                                .addPostFrameCallback((timeStamp) {
                              if (u.isNotEmpty) {
                                user.value = u.getAt(u.keyAt(0));
                              }
                            });
                            return ValueListenableBuilder<UserEntity?>(
                                valueListenable: user,
                                builder: (context, me, child) {
                                  return Text(
                                    me != null && me.walletBalace != null
                                        ? NumberFormat.compact().format(
                                            double.tryParse(me.walletBalace!))
                                        : "0",
                                    style: CustomStyles.smallTitleTextStyle,
                                  );
                                });
                          }),
                    )
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
