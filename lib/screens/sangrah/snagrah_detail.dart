import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/screens/pdf/view_pdf_screen.dart';

import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';
import 'package:http/http.dart' as http;
import 'package:sjdvs/utils/constents.dart';

class SangrahDetailScreen extends StatefulWidget {
  final String title;
  final String api;
  final String slug;
  final int tabLength;
  const SangrahDetailScreen(
      {super.key,
      required this.title,
      required this.api,
      required this.tabLength,
      required this.slug});
  @override
  _SangrahDetailScreenState createState() => _SangrahDetailScreenState();
}

class _SangrahDetailScreenState extends State<SangrahDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiProvider>(context, listen: false).fetchDetail2(widget.api);
    });
    _tabController = TabController(length: widget.tabLength, vsync: this);
  }

  @override
  Widget build(BuildContext context) {

    print("==slug===${ widget.slug}====");
    return CustomSafeArea(
        child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: AppColors.appThemColorColor,
          titleTextStyle:
              AppTextStyle.headingStyle.copyWith(color: Colors.white),
          title: Text(widget.title),
        ),
        body: Consumer<ApiProvider>(builder: (context, provider, _) {
          var data = provider.bhaktiSangrahDetailModal.data;

          if (data == null || provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: Center(
                    child: TabBar(
                        isScrollable: true,
                        labelStyle: AppTextStyle.drawerStyle,
                        controller: _tabController,
                        indicator: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.appThemColorColor,
                              width: 2.0,
                            ),
                          ),
                        ),
                        tabs: widget.slug == "pasataka-sagaraha"
                            ? [Tab(text: '${widget.title}')]
                            : data.tabs!.map((e) {
                                return Tab(text: '$e');
                              }).toList()),
                  ),
                ),
                Expanded(
                  child: widget.slug == "pasataka-sagaraha"
                      ? GestureDetector(
                          onTap: () async {
                            final url = '${Constants.imageBaseUrl}${data.pdf}';

                            final file = await loadNetwork(url);

                            openPDF(context, file);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Image.asset(
                              "assets/images/pdf.png",
                              height: 250,
                              width: 250,
                            ),
                          ))
                      : TabBarView(
                          controller: _tabController,
                          children: data.description!.map((e) {
                            return SingleChildScrollView(
                              child: Column(
                                children: [
                                  Html(
                                    data: e,
                                  ),
                                ],
                              ),
                            );
                          }).toList()),
                ),
              ],
            );
          }
        })));
  }

  void openPDF(BuildContext context, File file) => Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => PDFViewerPage(
                  file: file,
                  title: widget.title,
                )),
      );

  static Future<File> loadNetwork(String url) async {
    final response = await http.get(Uri.parse(url));

    final bytes = response.bodyBytes;

    return _storeFile(url, bytes);
  }

  static Future<File> _storeFile(String url, List<int> bytes) async {
    final filename = path.basename(url);
    final dir = await getApplicationDocumentsDirectory();

    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
