import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:get/get.dart';
import '../widget/simmer/simmer_list_view.dart';
import 'controller/search_place_controller.dart';

class SearchPlaceScreen extends StatelessWidget {
  final String placeApiKey;
  const SearchPlaceScreen(this.placeApiKey, {super.key});

  @override
  Widget build(BuildContext context) {
    final SearchPlaceController controller = Get.put(SearchPlaceController(placeApiKey));

    return CustomSafeArea(
        child: Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: TextField(
                controller: controller.textEditingController,
                autofocus: true,
                onChanged: controller.getSuggestions,
                decoration: const InputDecoration(
                  hintText: "Search Place..",
                  focusColor: Colors.white,
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  prefixIcon: Icon(Icons.location_on),
                ),
              ),
            ),
            Expanded(
              child:Obx(
                    () {
                  if (controller.isSuccess.isTrue) {
                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.placeList.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(controller.placeList[index]["description"]),
                          onTap: () => controller.selectPlace(controller.placeList[index]),
                        );
                      },
                    );
                  } else if (controller.isLoading.isTrue) {
                    return ListView.builder(
                      itemCount: 10,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return const SimmerListView();
                      },
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
