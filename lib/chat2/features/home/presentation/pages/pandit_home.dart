import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/pandit_home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/pandit_home_state.dart';
import 'package:sjdvs/chat2/features/home/domain/entities/pandit_lead_entity.dart';
import 'package:sjdvs/chat2/features/notification/notification_handler.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/widgets/custom_btn.dart';
import 'package:sjdvs/utils/constents.dart' as cons;
import 'package:url_launcher/url_launcher.dart';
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

import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/auth/change_password.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

class PanditHomePage extends StatefulWidget {
  static const String routeName = "pandit_home_page";
  const PanditHomePage({super.key});

  @override
  State<PanditHomePage> createState() => _PanditHomePageState();
}

class _PanditHomePageState extends State<PanditHomePage>
    with WidgetsBindingObserver {
  final userBox = UserEntityDataSource();
  ValueNotifier<UserEntity?> user = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
    initBox();
    getData();
  }

  getData() async {
    try {
      String pincode = cons.Constants.box.read("pincode").toString();
      context.read<PanditHomeCubit>().getPanditLeads(pincode);
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  void dispose() {
    user.dispose();
    super.dispose();
  }

  initBox() async {
    await userBox.init();
    user.value = userBox.getUserEntity();
    user.value = await user.value?.fetchMetaData();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: SafeArea(
          child: SizedBox(
            height: 50,
            child: CustomButton(
              text: AppLocalizations.of(context).translate('home'),
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  HomeScreen.routeName,
                  (route) => false,
                ); 
              },
            ),
          ),
        ),
        drawer: drawerHome(context),
        appBar: appBar(),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimensions.width3 * 6),
          child: BlocBuilder<PanditHomeCubit, PanditHomeState>(
            builder: (context, state) {
              if (state is PanditLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is PanditError) {
                return const Center(
                    child: Text("No Pandit Leads Found",
                        style: TextStyle(fontSize: 16)));
              }

              if (state is PanditLoaded) {
                final leads = state.panditLeads ?? [];

                if (leads.isEmpty) {
                  return const Center(child: Text("No Data Available"));
                }

                return ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  itemCount: leads.length,
                  itemBuilder: (context, index) {
                    final PanditLeadEntity lead = leads[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border:
                            Border.all(color: Colors.grey.shade300, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // TOP ROW (Avatar + Name + Time)
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: Colors.deepOrange.shade100,
                                  child: Text(
                                    lead.name.isNotEmpty
                                        ? lead.name[0].toUpperCase()
                                        : "?",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepOrange.shade800),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    lead.name,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),

                                // Stylish Time Chip
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    lead.time,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue.shade800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // PUJA TYPE
                            Row(
                              children: [
                                Icon(Icons.temple_hindu,
                                    size: 16,
                                    color: Colors.deepOrange.shade400),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "Puja: ${lead.pujaType} (${lead.pujaMode})",
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 6),

                            // LOCATION + PINCODE
                            Row(
                              children: [
                                Icon(Icons.location_on,
                                    size: 16, color: Colors.red.shade400),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    "${lead.location}, ${lead.pincode}",
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade800),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // CALL + WHATSAPP BUTTONS
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      try {
                                        final Uri url = Uri(
                                            scheme: "tel", path: lead.phone);
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(url);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      "Cannot make call")));
                                        }
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                                content: Text(e.toString())));
                                      }
                                    },
                                    icon: const Icon(Icons.call, size: 18),
                                    label: const Text("Call Now"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade700,
                                      foregroundColor: Colors.white,
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
                                      print(lead.phone);
                                      try{
                                        // Clean phone number (keep digits, add country code if needed)
                                        String phone =  '+91${lead.phone
                                            .replaceAll(RegExp(r'\D'), '')}';
                                        if (phone.isEmpty) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      "Invalid phone number")));
                                          return;
                                        }

                                        // Pre-filled message (URL-encoded)
                                        final String message = Uri.encodeComponent(
                                            "Hello, I'm contacting regarding your puja lead.");

                                        // Use wa.me link which works across platforms
                                        final Uri waUri = Uri.parse(
                                            "https://wa.me/$phone?text=$message");

                                        if (await canLaunchUrl(waUri)) {
                                          await launchUrl(waUri,
                                              mode: LaunchMode
                                                  .externalApplication);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      "WhatsApp is not available")));
                                        }
                                      } catch (e) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                                content: Text(e.toString())));
                                      }
                                    },
                                    icon:
                                        const FaIcon(FontAwesomeIcons.whatsapp),
                                    label: const Text("WhatsApp"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  void showLeadDetails(BuildContext context, PanditLeadEntity lead) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(lead.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Puja Type: ${lead.pujaType}"),
              Text("Mode: ${lead.pujaMode}"),
              Text("Location: ${lead.location}"),
              Text("Pincode: ${lead.pincode}"),
              Text("Date: ${lead.date}"),
              Text("Time: ${lead.time}"),
              Text("Phone: ${lead.phone}"),
              Text("Samagri: ${lead.isPujaSamagri}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        );
      },
    );
  }

  Drawer drawerHome(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(children: [
          SizedBox(
            height: 20,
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
                  // selected: _selectedIndex == 17,
                  onTap: () async {
                    showCupertinoModalBottomSheet(
                        context: context,
                        builder: (_) => SafeArea(
                              child: Material(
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
        ]),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: ValueListenableBuilder<UserEntity?>(
        valueListenable: user,
        builder: (context, value, child) {
          return Text(value?.userName ?? "Pandit");
        },
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 12),
          // child: Icon(Icons.account_circle, size: 30),
        )
      ],
    );
  }
}
