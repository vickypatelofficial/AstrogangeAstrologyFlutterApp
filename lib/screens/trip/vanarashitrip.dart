import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';

import 'package:provider/provider.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';

class VanarashiTripScreen extends StatefulWidget {
  final String catId;
  final String catName;

  const VanarashiTripScreen(
      {super.key, required this.catId, required this.catName});
  @override
  State<VanarashiTripScreen> createState() => _VanarashiTripScreenState();
}

class _VanarashiTripScreenState extends State<VanarashiTripScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchPages(Constants.page + "?category_id=${widget.catId}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: AppColors.white),
          title: Text('${widget.catName}'),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data = provider.pagesListModal.data;

          if (data == null || provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {
                     Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailScreen(
                                                                          isPuja: false,

                      title: '${data[index].title}', api: Constants.page+"?slug=${data[index].slug}",)),
                    );
                  },
                  child: Card(
                    elevation: 4.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(1.0),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(1.0),
                            child: CachedNetworkImage(
                              imageUrl:
                                  Constants.imageBaseUrl + data[index].image1!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                                  const PlaceHolderWidget(),
                              errorWidget: (context, url, error) =>
                                  const PlaceHolderWidget(),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            "${data[index].title}",
                            style: AppTextStyle.subheadingStyle,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }
        })));
  }
}
