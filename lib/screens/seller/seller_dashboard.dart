import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/seller_provider.dart';
import 'package:sjdvs/screens/seller/order_status_tile.dart';
import 'package:sjdvs/screens/seller/products.dart';
import 'package:sjdvs/screens/seller/seller_drawer.dart';
import 'package:sjdvs/screens/seller/seller_orders.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

class SellerDashboardScreen extends StatefulWidget {
  static const String routeName = "seller-home";

  @override
  State<SellerDashboardScreen> createState() => _SellerDashboardScreenState();
}

class _SellerDashboardScreenState extends State<SellerDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SellerProvider>(context, listen: false).fetchDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      drawer: SellerNavBar(),
      appBar: AppBar(
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
        title: Text(AppLocalizations.of(context).translate('seller_dashboard')),
      ),
      body: Consumer<SellerProvider>(builder: (context, provider, _) {
        if (provider.isLoading) {
          // Show a loading indicator while fetching data
          return Center(
            child: CircularProgressIndicator(),
          );
        } else if (provider.dashboardResponse.data == null) {
           return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    AppLocalizations.of(context).translate('overview'),
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.appThemColorColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDashboardCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SellerProductListScreen(),
                          ),
                        );
                      },
                      title: AppLocalizations.of(context).translate('products'),
                      value: '0',
                      icon: Icons.inventory,
                      gradientColors: [
                        Colors.purple[400]!,
                        Colors.purple[700]!,
                      ],
                    ),
                    _buildDashboardCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SellerOrdersScreen(
                              status: "All",
                              api: "",
                            ),
                          ),
                        );
                      },
                      title: AppLocalizations.of(context).translate('orders'),
                      value: '0',
                      icon: Icons.shopping_cart,
                      gradientColors: [
                        Colors.blue[400]!,
                        Colors.blue[700]!,
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    AppLocalizations.of(context).translate('completed_orders'),
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.appThemColorColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                CustomListTileCard(
                  color: Colors.blue,
                  leadingIcon: Icons.pending,
                  title: AppLocalizations.of(context).translate('pending'),
                  trailingCount: '0',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Pending",
                            api:
                                '?status=pending'), // Navigate to a screen that shows orders with 'Pending' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.pinkAccent,
                  leadingIcon: Icons.confirmation_num_outlined,
                  title: AppLocalizations.of(context).translate('confirm'),
                  trailingCount: '0',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Confirm",
                            api:
                                '?status=confirm'), // Navigate to a screen that shows orders with 'Confirm' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.red,
                  leadingIcon: Icons.cancel_outlined,
                  title: AppLocalizations.of(context).translate('cancelled'),
                  trailingCount: '0',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Cancelled",
                            api:
                                '?status=cancelled'), // Navigate to a screen that shows orders with 'Cancelled' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.green,
                  leadingIcon: Icons.done,
                  title: AppLocalizations.of(context).translate('delivered'),
                  trailingCount: '0',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Delivered",
                            api:
                                '?status=delivered'), // Navigate to a screen that shows orders with 'Delivered' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.black,
                  leadingIcon: Icons.history,
                  title: AppLocalizations.of(context).translate('returned'),
                  trailingCount: '0',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Returned",
                            api:
                                '?status=returned'), // Navigate to a screen that shows orders with 'Returned' status
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        
        } else {
          var data = provider.dashboardResponse.data;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    AppLocalizations.of(context).translate('overview'),
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.appThemColorColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDashboardCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SellerProductListScreen(),
                          ),
                        );
                      },
                      title: AppLocalizations.of(context).translate('products'),
                      value: '${data!.products}',
                      icon: Icons.inventory,
                      gradientColors: [
                        Colors.purple[400]!,
                        Colors.purple[700]!,
                      ],
                    ),
                    _buildDashboardCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SellerOrdersScreen(
                              status: "All",
                              api: "",
                            ),
                          ),
                        );
                      },
                      title: AppLocalizations.of(context).translate('orders'),
                      value: '${data.orders}',
                      icon: Icons.shopping_cart,
                      gradientColors: [
                        Colors.blue[400]!,
                        Colors.blue[700]!,
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    AppLocalizations.of(context).translate('completed_orders'),
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.appThemColorColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                CustomListTileCard(
                  color: Colors.blue,
                  leadingIcon: Icons.pending,
                  title: AppLocalizations.of(context).translate('pending'),
                  trailingCount: '${data.orderStatus!.pending}',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Pending",
                            api:
                                '?status=pending'), // Navigate to a screen that shows orders with 'Pending' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.pinkAccent,
                  leadingIcon: Icons.confirmation_num_outlined,
                  title: AppLocalizations.of(context).translate('confirm'),
                  trailingCount: '${data.orderStatus!.confirm}',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Confirm",
                            api:
                                '?status=confirm'), // Navigate to a screen that shows orders with 'Confirm' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.red,
                  leadingIcon: Icons.cancel_outlined,
                  title: AppLocalizations.of(context).translate('cancelled'),
                  trailingCount: '${data.orderStatus!.cancelled}',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Cancelled",
                            api:
                                '?status=cancelled'), // Navigate to a screen that shows orders with 'Cancelled' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.green,
                  leadingIcon: Icons.done,
                  title: AppLocalizations.of(context).translate('delivered'),
                  trailingCount: '${data.orderStatus!.delivered}',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Delivered",
                            api:
                                '?status=delivered'), // Navigate to a screen that shows orders with 'Delivered' status
                      ),
                    );
                  },
                ),
                Divider(),
                CustomListTileCard(
                  color: Colors.black,
                  leadingIcon: Icons.history,
                  title: AppLocalizations.of(context).translate('returned'),
                  trailingCount: '${data.orderStatus!.returned}',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SellerOrdersScreen(
                            status: "Returned",
                            api:
                                '?status=returned'), // Navigate to a screen that shows orders with 'Returned' status
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        
        
        }
      }),
    ));
  }

  // Card widget for dashboard stats with gradient colors
  Widget _buildDashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 4,
                offset: Offset(0, 2), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 40, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
