import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sjdvs/chat2/config/widgets/helpers.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/auth/change_password.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/seller/seller_registration.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

class SellerNavBar extends StatefulWidget {
  @override
  _SellerNavBarState createState() => _SellerNavBarState();
}

class _SellerNavBarState extends State<SellerNavBar>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  int _selectedIndex = 0;

  @override
  void initState() {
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
             
             Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => SellerSignupScreen(
                          isUpdate: true,
                        )),
              );
            },
            accountName: Text(
              '${Constants.box.read("access_token") == null ? AppLocalizations.of(context).translate('guest') : Constants.box.read("name")}',
              style: const TextStyle(color: Colors.white),
            ),
            accountEmail: Text(
              '${Constants.box.read("access_token") == null ? "guest@gmail.com" : Constants.box.read("email")}',
              style: const TextStyle(color: Colors.white),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.backgroundColor,
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl:
                      Constants.imageBaseUrl + "${Constants.box.read("image")}",
                  fit: BoxFit.cover,
                  width: 90,
                  height: 90,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) =>
                      Image.asset("assets/images/logo.png"),
                ),
              ),
            ),
            decoration: BoxDecoration(
              color: AppColors.appThemColorColor,
            ),
          ),
          ListTile(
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
            selected: _selectedIndex == 0,
            onTap: () {
              Navigator.of(context).pop();
              setState(() {
                _selectedIndex = 0;
              });
            },
          ),
          ListTile(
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
            selected: _selectedIndex == 88,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.pushNamedAndRemoveUntil(
                  context, HomeScreen.routeName, (route) => false);
              setState(() {
                _selectedIndex = 88;
              });
            },
          ),
          ListTile(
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
          ListTile(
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
              AppLocalizations.of(context).translate('rate_astrosane'),
              style: AppTextStyle.drawerStyle,
            ),
          ),
          ListTile(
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
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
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
                    builder: (context) => SellerSignupScreen(
                          isUpdate: true,
                        )),
              );
              setState(() {
                _selectedIndex = 9;
              });
            },
          ),
          ListTile(
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.lock),
            title: Text(
              AppLocalizations.of(context).translate('change_password'),
              style: AppTextStyle.drawerStyle,
            ),
            selected: _selectedIndex == 12,
            onTap: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ChangePasswordScreen(isSeller: true)),
              );
              setState(() {
                _selectedIndex = 12;
              });
            },
          ),
          ListTile(
            minVerticalPadding: 0,
            dense: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            selectedTileColor: const Color.fromARGB(255, 250, 236, 193),
            leading: const Icon(Icons.logout),
            title: Text(
              AppLocalizations.of(context).translate('logout'),
              style: AppTextStyle.drawerStyle,
            ),
            onTap: () async {
              Navigator.of(context).pop();
              await showCupertinoDialog(
                context: context,
                builder: (context) => CupertinoAlertDialog(
                  title: Text(AppLocalizations.of(context).translate('logout')),
                  content: Text(
                    AppLocalizations.of(context).translate('logout_message'),
                  ),
                  actions: [
                    CupertinoDialogAction(
                      child: Text(
                        AppLocalizations.of(context).translate('cancel'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    CupertinoDialogAction(
                      child: Text(
                        AppLocalizations.of(context).translate('confirm'),
                        style: AppTextStyle.drawerStyle,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        BlocProvider.of<AuthCubit>(context).signOut();
                        Navigator.pushNamedAndRemoveUntil(
                            context, HomeScreen.routeName, (route) => false);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
