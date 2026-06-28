import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/placholder.dart';

class GalleryScreen extends StatefulWidget {
  final String title;
  final String type;
  final String categoryId;
  GalleryScreen(
      {super.key,
      required this.type,
      required this.categoryId,
      required this.title});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchGallary(widget.type, widget.categoryId);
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
          title: Text(widget.title),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data = provider.gallaryResponse.data;

          if (data == null || provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                var data2 = data[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FullImageScreen(imageUrl: data2.image!),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: Constants.imageBaseUrl + data2.image!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => SpinKitCircle(
                          color: AppColors.appThemColorColor,
                          size: 50.0,
                        ),
                        errorWidget: (context, url, error) =>
                            PlaceHolderWidget(),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        })));
  }
}

class FullImageScreen extends StatelessWidget {
  final String imageUrl;

  const FullImageScreen({Key? key, required this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CachedNetworkImage(
            imageUrl: Constants.imageBaseUrl + imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) => SpinKitCircle(
              color: AppColors.appThemColorColor,
              size: 50.0,
            ),
            errorWidget: (context, url, error) => PlaceHolderWidget(),
          ),
        ),
      ),
    ));
  }
}
