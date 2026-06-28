import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/sangrah/pdf_detail_view.dart';
import 'package:sjdvs/screens/sangrah/snagrah_detail.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/astrology_card3.dart';

class SangrahSubCategoryScreen extends StatefulWidget {
  final String catId;
  final String catName;
  final String catSlug;

  const SangrahSubCategoryScreen({
    super.key,
    required this.catId,
    required this.catName,
    required this.catSlug,
  });

  @override
  State<SangrahSubCategoryScreen> createState() =>
      _SangrahSubCategoryScreenState();
}

class _SangrahSubCategoryScreenState extends State<SangrahSubCategoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchPages2(
        "${Constants.bhaktiSangrah}?category_id=${widget.catId}",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle: AppTextStyle.headingStyle.copyWith(color: Colors.white),
        title: Text(widget.catName),
      ),
      body: Consumer<ApiProvider>(
        builder: (context, provider, _) {
          var data = provider.subBhaktiSangrahModal.data;

          if (data == null || provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.separated(
              key: PageStorageKey("sangrahList_${widget.catId}"), // 🔥 important
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              itemCount: data.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                return AstrologyCard3(
                  onPressed: () {
                    if (widget.catId == "16" || widget.catId == "20"|| widget.catId == "23") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PdfDetailScreen(
                            title: data[index].title ?? '',
                            api:
                                "${Constants.bhaktiSangrah}?slug=${data[index].slug}",
                            tabLength: 1,
                            slug: "pasataka-sagaraha",
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SangrahDetailScreen(
                            title: data[index].title ?? '',
                            api:
                                "${Constants.bhaktiSangrah}?slug=${data[index].slug}",
                            tabLength: data[index].tabs?.length ?? 1,
                            slug: data[index].slug ?? '',
                          ),
                        ),
                      );
                    }
                  },
                  imagePath: data[index].image ?? '',
                  title: data[index].title ?? '',
                );
              },
            );
          }
        },
      ),
    ));
  }
}
