// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/config/utils/diamention.dart';
import 'package:sjdvs/main.dart';

import 'package:sjdvs/models/home_data_response.dart' as HomeData;
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/detail/view_detail_screen.dart';
import 'package:sjdvs/screens/festival_calender/festival_callender.dart';
import 'package:sjdvs/screens/gallary/gallary_screen.dart';
import 'package:sjdvs/screens/gallary/video_galary.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/poja/pujabooking_screen.dart';
import 'package:sjdvs/screens/poja/search_puja_screen.dart';
import 'package:sjdvs/screens/product/product_list.dart';
import 'package:sjdvs/screens/product/view_puja_smagri.dart';
import 'package:sjdvs/screens/sangrah/sangrah_category.dart';
import 'package:sjdvs/screens/sangrah/sangrah_subcategory.dart';

import 'package:sjdvs/screens/trip/vanarashitrip.dart';
import 'package:sjdvs/utils/common_navigation_links.dart';
import 'package:sjdvs/utils/constents.dart';
import 'package:sjdvs/widgets/astology_card.dart';
import 'package:sjdvs/widgets/astrology_card2.dart';
import 'package:sjdvs/widgets/btn.dart';
import 'package:sjdvs/widgets/btn2.dart';
import 'package:sjdvs/widgets/common_card.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/url_launcher_helper.dart';

class ActualCarousel extends StatefulWidget {
  final List<HomeData.Page> images;

  const ActualCarousel({Key? key, required this.images}) : super(key: key);

  @override
  State<ActualCarousel> createState() => _ActualCarouselState();
}

class _ActualCarouselState extends State<ActualCarousel> {
  int _currentIndex = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          width: double.infinity,
          child: Stack(
            alignment: AlignmentDirectional.center,
            children: [
              CarouselSlider.builder(
                carouselController: _controller,
                itemCount: widget.images.length,
                itemBuilder: (context, index, realIndex) {
                  String imageUrl =
                      Constants.imageBaseUrl + widget.images[index].image!;
                  String webUrl = widget.images[index].link == null
                      ? ""
                      : widget.images[index].link!;
                  String type = widget.images[index].type == null
                      ? ""
                      : widget.images[index].type!;

                  return GestureDetector(
                    onTap: () {
                      handlePopupNavigation(
                        context,
                        type,
                        webUrl,
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(color: Colors.red),
                          ),
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error, color: Colors.red),
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  aspectRatio: 16 / 8,
                  viewportFraction: 1,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
              ),
            ],
          ),
        ),

        /// **Indicator**
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.images.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 5),
              width: _currentIndex == index ? 20 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: _currentIndex == index
                    ? Theme.of(context).primaryColor
                    : Theme.of(context).primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(50),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class ActualAstrology extends StatelessWidget {
  List<HomeData.Page>? pages;
  ActualAstrology({
    Key? key,
    required this.pages,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5.0,
        childAspectRatio: 9 / 3, // Set the aspect ratio to 3:2
      ),
      itemCount: pages!.length > 6 ? 6 : pages!.length,
      itemBuilder: (context, index) {
        if (index == 5) {
          // Render the "View All" button at the last index
          return IconButtonWithText(
              icon: Icons.arrow_forward_rounded,
              text: localizations.translate('view_all'),
              onPressed: () {
                String api =
                    "${Constants.box.read("selectedLanguage") == "hi" ? "category_id=20" : "category_id=9"}";
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ViewDetailScreen(
                      isProductList: false,
                      isTrip: false,
                      isPujaBokking: false,
                      title: localizations.translate('astrology'),
                      api: Constants.page + "?$api",
                    ),
                  ),
                );
              });
        } else if (index == 4) {
          return AstrologyCard5(
            imagePath: "assets/images/calender.jpeg",
            title: AppLocalizations.of(context).translate("Festival_Calendar"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => FestivalCallenderScreen(
                        title:
                            "${AppLocalizations.of(context).translate("Festival_Calendar")}")),
              );
            },
          );
        } else {
          return AstrologyCard(
            imagePath: pages![index].image1! ?? "",
            title: pages![index].title! ?? "",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DetailScreen(
                                                                    isPuja: false,

                          title: pages![index].title!,
                          api: Constants.page + "?slug=${pages![index].slug}",
                        )),
              );
            },
          );
        }
      },
    );
  }
}

class ActualPujaBooking extends StatelessWidget {
  List<HomeData.Page> pujaCategories;
  ActualPujaBooking({
    Key? key,
    required this.pujaCategories,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Display 3 cards in each row
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0, // Set the aspect ratio to 3:2
      ),
      itemCount: pujaCategories.length > 6 ? 6 : pujaCategories.length,
      itemBuilder: (context, index) {
        if (index == 5) {
          // Render the "View All" button at the last index
          return IconButtonWithText2(
            icon: Icons.arrow_forward_rounded,
            text: localizations.translate('view_all'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchPujaScreen(
                    isProductList: false,
                    isTrip: false,
                    isPujaBokking: true,
                    title: localizations.translate('puja_booking'),
                    api: Constants.pujaCategories,
                  ),
                ),
              );
            },
          );
        } else {
          // Render actual Puja Booking card for other indices
          return CommonCard(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PujaBookingScreen(
                          catId: pujaCategories[index].id.toString(),
                          catName: '${pujaCategories[index].title}',
                        )),
              );
            },
            imagePath: pujaCategories[index].image! ?? "",
            title: pujaCategories[index].title! ?? "",
          );
        }
      },
    );
  }
}

class ActualPujaSamagri extends StatelessWidget {
  List<HomeData.Page> productCategories;
  ActualPujaSamagri({
    Key? key,
    required this.productCategories,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 9 / 2.9, // Set the aspect ratio to 3:2
      ),
      itemCount: productCategories.length > 6 ? 6 : productCategories.length,
      itemBuilder: (context, index) {
        if (index == 5) {
          // Render the "View All" button at the last index
          return SizedBox(
            height: 80,
            child: IconButtonWithText(
                icon: Icons.arrow_forward_rounded,
                text: localizations.translate('view_all'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ViewPujaSamagriDetailScreen(
                        title: localizations.translate('puja_samagri'),
                        api: Constants.productCategories,
                      ),
                    ),
                  );
                }),
          );
        } else {
          // Render actual Puja Samagri card for other indices
          return AstrologyCard(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ProductListScreen(
                          catId: '${productCategories[index].id}',
                          catName: '${productCategories[index].title!}',
                        )),
              );
            },
            imagePath: productCategories[index].image!,
            title: productCategories[index].title!,
          );
        }
      },
    );
  }
}

class ActualVanarsiTrip extends StatelessWidget {
  List<HomeData.Category> pageCategories;
  ActualVanarsiTrip({
    Key? key,
    required this.pageCategories,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Display 3 cards in each row
        crossAxisSpacing: 10,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0, // Set the aspect ratio to 3:2
      ),
      itemCount: pageCategories.length > 6 ? 6 : pageCategories.length,
      itemBuilder: (context, index) {
        if (index == 5) {
          // Render the "View All" button at the last index
          return IconButtonWithText2(
            icon: Icons.arrow_forward_rounded,
            text: localizations.translate('view_all'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ViewDetailScreen(
                    isProductList: false,
                    isTrip: true,
                    isPujaBokking: false,
                    title: localizations.translate('varanasi_trip'),
                    api: Constants.pageCategories,
                  ),
                ),
              );
            },
          );
        } else {
          // Render actual Puja Booking card for other indices
          return CommonCard(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => VanarashiTripScreen(
                          catId: '${pageCategories[index].id}',
                          catName: '${pageCategories[index].name}',
                        )),
              );
            },
            imagePath: pageCategories[index].image! ?? "",
            title: pageCategories[index].name ?? "",
          );
        }
      },
    );
  }
}

class ActualGallery extends StatefulWidget {
  final ApiProvider provider;
  ActualGallery({super.key, required this.provider});

  @override
  State<ActualGallery> createState() => _ActualGalleryState();
}

class _ActualGalleryState extends State<ActualGallery> {
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.microtask(() {
        widget.provider.fetchGallaryCategories();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApiProvider>(builder: (context, provider, _) {
      return provider.isHomeLoading3
          ? ShimmerGallery()
          : provider.gallaryCategoryResponse.data == null
              ? const SizedBox()
              : GridView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 8.0,
                    childAspectRatio: 1.0 / 1.0,
                  ),
                  itemCount: provider.gallaryCategoryResponse.data!.length,
                  itemBuilder: (context, index) {
                    var data = provider.gallaryCategoryResponse.data![index];
                    return CommonCard(
                      imagePath: data.image == null ? "" : data.image!,
                      title: data.name == null ? "" : data.name!,
                      onPressed: () {
                        index == 1
                            ? Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => VideoListScreen(
                                          title: "${data.name}",
                                          categoryId: "${data.id}",
                                        )),
                              )
                            : Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => GalleryScreen(
                                          title: "${data.name}",
                                          type: "image",
                                          categoryId: "${data.id}",
                                        )),
                              );
                      },
                    );
                  },
                );
    });
  }
}

class ActualBaktiSangrah extends StatefulWidget {
  ActualBaktiSangrah({
    Key? key,
  }) : super(key: key);

  @override
  State<ActualBaktiSangrah> createState() => _ActualBaktiSangrahState();
}

class _ActualBaktiSangrahState extends State<ActualBaktiSangrah> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchPagesHome2(Constants.bhaktiSangrahCategories);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ApiProvider>(builder: (context, provider, _) {
      var data = provider.pagesListModal3.data;

      if (provider.isHomeLoading2) {
        return ShimmerBaktiSangrah();
      } else {
        return data == null
            ? ShimmerBaktiSangrah()
            : GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 9 / 3,
                ),
                itemCount: data.length > 6 ? 6 : data.length,
                itemBuilder: (context, index) {
                  if (index == 6) {
                    return IconButtonWithText(
                        icon: Icons.arrow_forward_rounded,
                        text:
                            AppLocalizations.of(context).translate('view_all'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const SangrahCategoryScreen()),
                          );
                        });
                  } else {
                    return AstrologyCard2(
                      imagePath: "assets/images/logo.png",
                      title: data[index].name == null ? "" : data[index].name!,
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SangrahSubCategoryScreen(
                                      catName: "${data[index].name}",
                                      catId: data[index].id.toString(),
                                      catSlug: data[index].slug.toString(),
                                    )));
                      },
                    );
                  }
                });
      }
    });
  }
}
