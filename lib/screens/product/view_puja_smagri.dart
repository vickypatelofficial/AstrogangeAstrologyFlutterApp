// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/product/product_list.dart';
import 'package:sjdvs/screens/product/product_puja_samagree_search.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:sjdvs/widgets/common_card.dart';

class ViewPujaSamagriDetailScreen extends StatefulWidget {
  final String api;
  final String title;

  const ViewPujaSamagriDetailScreen({
    Key? key,
    required this.title,
    required this.api,
  }) : super(key: key);

  @override
  State<ViewPujaSamagriDetailScreen> createState() =>
      _ViewPujaSamagriDetailScreenState();
}

class _ViewPujaSamagriDetailScreenState
    extends State<ViewPujaSamagriDetailScreen> {
 

 List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: Icon(Icons.search),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => PujaSamagriSearchScreen(
                api: widget.api,
                    title: widget.title,
                    
                  )));
        },
      ),
    ];
  }
  
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false)
          .fetchViewDetailPages(widget.api);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle: AppTextStyle.headingStyle.copyWith(color: AppColors.white),
          title: Text(widget.title),
          actions: _buildAppBarActions(),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data2 = provider.pagesListModal4.data;

          if (data2 == null || provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            var data =
               provider.pagesListModal4.data;

         
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 2.0 / 1.9,
                ),
                itemCount: data!.length,
                itemBuilder: (context, index) {
                  return CommonCard(
                    imagePath: data[index].image == null
                        ? data[index].image1!
                        : data[index].image!,
                    title: data[index].name == null
                        ? data[index].title!
                        : data[index].name!,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProductListScreen(
                                    catId: '${data[index].id}',
                                    catName: '${data[index].title!}',
                                  )));
                    },
                  );
                },
              ),
            );
          }
        })));
  }
}
