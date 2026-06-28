import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/sangrah/sangrah_subcategory.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';

import 'package:sjdvs/widgets/astrology_card2.dart';

class SangrahCategoryScreen extends StatefulWidget {
  const SangrahCategoryScreen({super.key});

  @override
  State<SangrahCategoryScreen> createState() => _SangrahCategoryScreenState();
}

class _SangrahCategoryScreenState extends State<SangrahCategoryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchPages(Constants.bhaktiSangrahCategories);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(AppLocalizations.of(context).translate('sangrah')),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data = provider.pagesListModal.data;

          if (data == null || provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return ListView.separated(
                separatorBuilder: (context, index) => SizedBox(
                      height: 10,
                    ),
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return AstrologyCard4(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SangrahSubCategoryScreen(
                                    catName: "${data[index].name}",
                                    catId: data[index].id.toString(),
                                    catSlug: data[index].slug.toString(),
                                  )),
                        );
                      },
                      imagePath: "assets/images/logo.png",
                      title: data[index].name!);
                });
          }
        })));
  }
}
