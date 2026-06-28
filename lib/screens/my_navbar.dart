import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/config/utils/text_styles.dart';
import 'package:sjdvs/chat2/config/widgets/gradient_button.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';

import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/auth/change_password.dart';

import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/laguage/language_screen.dart';
import 'package:sjdvs/screens/orders/orders_screen.dart';
import 'package:sjdvs/screens/orders/transaction_screen.dart';
import 'package:sjdvs/screens/seller/seller_dashboard.dart';
import 'package:sjdvs/screens/seller/seller_login.dart';
import 'package:sjdvs/screens/seller/seller_registration.dart';
import 'package:sjdvs/screens/seller/user_order_list.dart';
import 'package:sjdvs/screens/user/user_profile.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class NavBar extends StatefulWidget {
  @override
  _NavBarState createState() => _NavBarState();
}

class _NavBarState extends State<NavBar>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final userBox = UserEntityDataSource();
  int _selectedIndex = 0;

  initBox() async {
    await userBox.init();
  }

  @override
  void initState() {
    initBox();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            onDetailsPressed: () {
              if (Constants.box.read("access_token") == null) {
                Navigator.of(context).pop();
              }else if (Constants.box.read("userType") == "Seller") {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SellerSignupScreen(
                            isUpdate: true,
                          )),
                );
              } else {
                // if (
                //     (cons.Constants.box
                //             .read("userType")
                //             .toString()
                //             .toLowerCase() !=
                //         'user'))
                //  {
                //   return;
                // }
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const UserProfileScreen()),
                );
              }
            },
            accountName: Text(
              '${Constants.box.read("access_token") == null ? AppLocalizations.of(context).translate('guest') : Constants.box.read("name")}',
              style: const TextStyle(color: Colors.white),
            ),
            accountEmail: Text(
              '${Constants.box.read("access_token") == null ? "+911234567890" : Constants.box.read("phone")}',
              style: const TextStyle(color: Colors.white),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.backgroundColor,
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl:
                      "${Constants.imageBaseUrl}${Constants.box.read("image")}",
                  fit: BoxFit.cover,
                  width: 90,
                  height: 90,
                  placeholder: (context, url) =>
                      const CircularProgressIndicator(),
                  errorWidget: (context, url, error) =>
                      Image.asset("assets/images/logo.png"),
                ),
              ),
            ),
            decoration: const BoxDecoration(
              color: AppColors.appThemColorColor,
            ),
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.home),
            title: Text(
              AppLocalizations.of(context).translate('home'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 0,
            onTap: () {
              Navigator.of(context).pop();
              setState(() {
                _selectedIndex = 0;
              });
            },
          ),
          Constants.box.read("userType") == "Seller"
              ? ListTile(
                  visualDensity: VisualDensity.compact,
                  minVerticalPadding: 0,
                  dense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
                  leading: const Icon(Icons.dashboard),
                  title: Text(
                    AppLocalizations.of(context).translate('seller_dashboard'),
                    style: AppTextStyle.drawerStyle,
                  ),
                  selected: _selectedIndex == 19,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.pushNamedAndRemoveUntil(context,
                        SellerDashboardScreen.routeName, (route) => false);
                    setState(() {
                      _selectedIndex = 19;
                    });
                  },
                )
              : const SizedBox(),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.contact_emergency),
            title: Text(
              AppLocalizations.of(context).translate('about_us'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 1,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DetailScreen(
                          isPuja: false,
                          title: AppLocalizations.of(context)
                              .translate('about_us'),
                          api: "${Constants.page}?slug=about-us",
                        )),
              );
              setState(() {
                _selectedIndex = 1;
              });
            },
          ),
          if (cons.Constants.box.read("userType").toString().toLowerCase() !=
              'pandit')
            ListTile(
              visualDensity: VisualDensity.compact,
              minVerticalPadding: 0,
              dense: true,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
              leading: const Icon(Icons.question_answer),
              title: Text(
                AppLocalizations.of(context).translate('pandit_register'),
                style: AppTextStyle.drawerStyle,
              ),
              selected: _selectedIndex == 13,
              onTap: () {
                Navigator.of(context).pop();
                Navigator.pushNamed(
                  context,
                  "/pandit_registration",
                );
                setState(() {
                  _selectedIndex = 13;
                });
              },
            ),

          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.question_answer),
            title: Text(
              AppLocalizations.of(context).translate('enquiry_now'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 3,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, "/enquiry", arguments: {
                "title": AppLocalizations.of(context).translate('enquiry_now'),
                "type": "Enquiry Now"
              });
              setState(() {
                _selectedIndex = 3;
              });
            },
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.ac_unit_outlined),
            title: Text(
              AppLocalizations.of(context).translate('contact_us'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 4,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DetailScreen(
                          isPuja: false,
                          title: AppLocalizations.of(context)
                              .translate('contact_us'),
                          api: "${Constants.page}?slug=contact-us",
                        )),
              );
              setState(() {
                _selectedIndex = 4;
              });
            },
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.ac_unit_outlined),
            title: Text(
              AppLocalizations.of(context).translate('kundli'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 14,
            onTap: () {
              Navigator.of(context).pop();

              Navigator.pushNamed(context, "/hand_made_kundali", arguments: {
                "title": AppLocalizations.of(context).translate('kundli'),
                "type": "HandMadeKundli"
              });
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //       builder: (context) => DetailScreen(
              //             title:
              //                 AppLocalizations.of(context).translate('kundli'),
              //             api: "${Constants.page}?slug=kundali",
              //           )),
              // );
              setState(() {
                _selectedIndex = 14;
              });
            },
          ),
// Add more localized ListTile widgets here

          ListTile(
            visualDensity: VisualDensity.compact,
            onTap: () {
              Navigator.of(context).pop();
              launchURL(Constants.playStoreUrl);
            },
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.star),
            title: Text(
              AppLocalizations.of(context).translate(
                'rate_astrosane',
              ),
              style: AppTextStyle.drawerStyle,
            ),
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            title: Text(
              AppLocalizations.of(context).translate('share_app'),
              style: AppTextStyle.drawerStyle,
            ),
            leading: const Icon(Icons.share),
            selected: _selectedIndex == 6,
            onTap: () async {
              Navigator.of(context).pop();
              await Share.share(Constants.playStoreUrl);
              setState(() {
                _selectedIndex = 6;
              });
            },
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            title: Text(
              AppLocalizations.of(context).translate('change_language'),
              style: AppTextStyle.drawerStyle,
            ),
            leading: const Icon(Icons.language),
            selected: _selectedIndex == 7,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LanguageScreen()),
              );
              setState(() {
                _selectedIndex = 7;
              });
            },
          ),
          ListTile(
            visualDensity: VisualDensity.compact,
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            title: Text(
              AppLocalizations.of(context).translate('donation'),
              style: AppTextStyle.drawerStyle,
            ),
            leading: const Icon(Icons.share),
            selected: _selectedIndex == 8,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, "/enquiry", arguments: {
                "title": AppLocalizations.of(context).translate('donation'),
                "type": "Donation"
              });
              setState(() {
                _selectedIndex = 8;
              });
            },
          ),

          (Constants.box.read("access_token") == null ||
                  (cons.Constants.box
                          .read("userType")
                          .toString()
                          .toLowerCase() ==
                      'pandit'))
              ? const SizedBox()
              : Constants.box.read("userType") == "Astrologer" ||
                      Constants.box.read("userType") == "Seller"
                  ? SizedBox()
                  : ListTile(
                      visualDensity: VisualDensity.compact,
                      minVerticalPadding: 0,
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 20),
                      selectedTileColor:
                          const Color.fromARGB(255, 250, 236, 193),
                      leading: const Icon(Icons.account_circle),
                      title: Text(
                        AppLocalizations.of(context).translate('view_profile'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      selected: _selectedIndex == 9,
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const UserProfileScreen()),
                        );
                        setState(() {
                          _selectedIndex = 9;
                        });
                      },
                    ),
          (Constants.box.read("access_token") == null ||
                  (cons.Constants.box
                          .read("userType")
                          .toString()
                          .toLowerCase() ==
                      'pandit'))
              ? const SizedBox()
              : Constants.box.read("userType") == "Astrologer" ||
                      Constants.box.read("userType") == "Seller"
                  ? SizedBox()
                  : ListTile(
                      visualDensity: VisualDensity.compact,
                      minVerticalPadding: 0,
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 20),
                      selectedTileColor:
                          const Color.fromARGB(255, 250, 236, 193),
                      leading: const Icon(Icons.payment),
                      title: Text(
                        AppLocalizations.of(context)
                            .translate('my_transactions'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      selected: _selectedIndex == 10,
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TranssctionScreen()),
                        );
                        setState(() {
                          _selectedIndex = 10;
                        });
                      },
                    ),
          (Constants.box.read("access_token") == null ||
                  (cons.Constants.box
                          .read("userType")
                          .toString()
                          .toLowerCase() ==
                      'pandit'))
              ? const SizedBox()
              : Constants.box.read("userType") == "Astrologer" ||
                      Constants.box.read("userType") == "Seller"
                  ? SizedBox()
                  : ListTile(
                      visualDensity: VisualDensity.compact,
                      minVerticalPadding: 0,
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 20),
                      selectedTileColor:
                          const Color.fromARGB(255, 250, 236, 193),
                      leading: const Icon(Icons.shopping_cart),
                      title: Text(
                        AppLocalizations.of(context).translate('my_orders'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      selected: _selectedIndex == 11,
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => UserOrdersScreen(
                                    status: 'Pending',
                                    api: '',
                                  )),
                        );
                        setState(() {
                          _selectedIndex = 11;
                        });
                      },
                    ),

          (Constants.box.read("access_token") == null ||
                  (cons.Constants.box
                          .read("userType")
                          .toString()
                          .toLowerCase() ==
                      'pandit'))
              ? const SizedBox()
              : Constants.box.read("userType") == "Seller"
                  ? SizedBox()
                  : ListTile(
                      visualDensity: VisualDensity.compact,
                      minVerticalPadding: 0,
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 20),
                      selectedTileColor:
                          const Color.fromARGB(255, 250, 236, 193),
                      leading: const Icon(Icons.lock),
                      title: Text(
                        AppLocalizations.of(context)
                            .translate('change_password'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      selected: _selectedIndex == 12,
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  ChangePasswordScreen(isSeller: false)),
                        );
                        setState(() {
                          _selectedIndex = 12;
                        });
                      },
                    ),

          Constants.box.read("access_token") != null
              ? const SizedBox()
              : ListTile(
                  visualDensity: VisualDensity.compact,
                  minVerticalPadding: 0,
                  dense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
                  leading: const Icon(Icons.login),
                  title: Text(
                    AppLocalizations.of(context).translate('seller_login'),
                    style: AppTextStyle.drawerStyle,
                  ),
                  selected: _selectedIndex == 21,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SellerLoginPage()),
                    );
                    setState(() {
                      _selectedIndex = 2;
                    });
                  },
                ),
          Constants.box.read("access_token") != null
              ? const SizedBox()
              : ListTile(
                  visualDensity: VisualDensity.compact,
                  minVerticalPadding: 0,
                  dense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
                  leading: const Icon(Icons.login),
                  title: Text(
                    AppLocalizations.of(context).translate('seller_register'),
                    style: AppTextStyle.drawerStyle,
                  ),
                  selected: _selectedIndex == 22,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SellerSignupScreen(
                                isUpdate: false,
                              )),
                    );
                    setState(() {
                      _selectedIndex = 22;
                    });
                  },
                ),
          Constants.box.read("access_token") != null
              ? const SizedBox()
              : ListTile(
                  visualDensity: VisualDensity.compact,
                  minVerticalPadding: 0,
                  dense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
                  leading: const Icon(Icons.create),
                  title: Text(
                    AppLocalizations.of(context).translate('login') +
                        "/" +
                        AppLocalizations.of(context).translate('register'),
                    style: AppTextStyle.drawerStyle,
                  ),
                  selected: _selectedIndex == 15,
                  onTap: () {
                    Navigator.of(context).pop();

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                    setState(() {
                      _selectedIndex = 15;
                    });
                  },
                ),

          Constants.box.read("access_token") == null
              ? const SizedBox()
              : ListTile(
                  minVerticalPadding: 0,
                  dense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
                  title: Text(
                    AppLocalizations.of(context).translate('logout'),
                    style: AppTextStyle.drawerStyle,
                  ),
                  leading: const Icon(Icons.exit_to_app),
                  selected: _selectedIndex == 17,
                  onTap: () async {
                    showCupertinoModalBottomSheet(
                        context: context,
                        builder: (_) => Material(
                              child: SafeArea(
                                child: ListView(
                                    physics: const ClampingScrollPhysics(),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: Dimensions.width3 * 6),
                                    shrinkWrap: true,
                                    children: [
                                      addVerticalSpace(20),
                                      Text(
                                        "Are Your Sure?",
                                        style: CustomStyles.headingTextStyle
                                            .copyWith(
                                                color: AppColors
                                                    .appThemColorColor),
                                      ),
                                      Text(
                                        "do you want to sign out of astro sane?",
                                        style: CustomStyles.smallTitleTextStyle,
                                      ),
                                      addVerticalSpace(40),
                                      Row(
                                        children: [
                                          Expanded(
                                              child: BlocProvider<AuthCubit>(
                                            create: (BuildContext context) =>
                                                di.call(),
                                            child: BlocConsumer<AuthCubit,
                                                    AuthState>(
                                                listener: (context, state) {
                                              if (state is AuthInitial) {
                                                Navigator
                                                    .pushNamedAndRemoveUntil(
                                                        context,
                                                        HomeScreen.routeName,
                                                        (route) => false);
                                              }
                                            }, builder: (context, state) {
                                              return GradientButton(
                                                  child: state is AuthLoaded
                                                      ? buttonLoading()
                                                      : const Text("Yes"),
                                                  onPressed: () async {
                                                    Constants.box.erase();
                                                    BlocProvider.of<AuthCubit>(
                                                            context)
                                                        .signOut();

                                                    await userBox.clearBox();
                                                    Constants.box.erase();
                                                  });
                                            }),
                                          )),
                                          Expanded(
                                              child: CupertinoButton(
                                                  child: const Text("No"),
                                                  onPressed: () =>
                                                      Navigator.pop(_))),
                                        ],
                                      )
                                    ]),
                              ),
                            ));
                  },
                ),

          SizedBox(
            height: 50,
          ),
        ],
      ),
    );
  }
}
