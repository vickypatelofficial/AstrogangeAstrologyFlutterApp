import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../../../../utils/images.dart';
import '../../../utils/common_mehtods.dart';
import '../model/data/vedic_data.dart';
import '../searchPlace/search_place_screen.dart';
import '../widget/custom_app_bar.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../controller/panchang_controller.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';
import '../widget/text/custom_text_regular.dart';
import 'package:sjdvs/utils/constents.dart';

class PanchangDetailScreen extends StatelessWidget {
  PanchangDetailScreen({super.key});
  final PanchangController controller = Get.put(PanchangController());
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _birthTimeController = TextEditingController();
  final TextEditingController _birthPlaceController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
   String? birthPlace = Constants.box.read("birthPlace");
    String? latitude = Constants.box.read("latitude");
    String? longitude = Constants.box.read("longitude");

    // Static default values
    String staticBirthPlace = "New Delhi, India";
    String staticLatitude = "28.6139";
    String staticLongitude = "77.2088";

    // Use stored values if available, otherwise fallback to static values
    _latitudeController.text = latitude ?? staticLatitude;
    _longitudeController.text = longitude ?? staticLongitude;
    _birthPlaceController.text = birthPlace ?? staticBirthPlace;
    _birthDateController.text = CommonMethods().getCurrentDate();
    _birthTimeController.text = CommonMethods().getCurrentTime();
    _birthDateController.text = CommonMethods().getCurrentDate();
    _birthTimeController.text = CommonMethods().getCurrentTime();
    KundliData data = KundliData(
        "",
        _birthDateController.text.toString(),
        _birthTimeController.text.toString(),
        '5.5',
        _latitudeController.text.toString(),
        _longitudeController.text.toString(),
        _birthPlaceController.text.toString(),
        'en');
    controller.getPanchang(data);
    return CustomSafeArea(
      child: Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context).translate('panchang')),
      body: SingleChildScrollView(
        child: Obx(
              () {
            if (controller.isPanchangLoading.value) {
              return ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return const SimmerListView();
                },
              );
            } else if (controller.panchangModel.status == 200) {
              return  Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        String? placeApiKey = Constants.placeAPiKey;
                        var result = await Get.to(SearchPlaceScreen(placeApiKey.toString()));
                        if (result != null) {
                          _birthPlaceController.text = result['name'].toString();
                          _latitudeController.text = result['latitude'].toString();
                          _longitudeController.text = result['longitude'].toString();
    
                          Constants.box.write("birthPlace",result['name'].toString());
                          Constants.box.write("latitude",result['latitude'].toString());
                           Constants.box.write("longitude", result['longitude'].toString());
    
                          data = KundliData(
                              "",
                              _birthDateController.text.toString(),
                              _birthTimeController.text.toString(),
                              '5.5',
                              _latitudeController.text.toString(),
                              _longitudeController.text.toString(),
                              _birthPlaceController.text.toString(),
                              'en');
                          controller.getPanchang(data);
                        }
                      },
                      child: TextFormField(
                        controller: _birthPlaceController,
                        style: const TextStyle(color: AppColors.black1,
                            fontSize: Dimensions.fontSizeDefault),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          filled: true,
                          fillColor: AppColors.colorPrimaryLight,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                            borderSide: BorderSide.none,
                          ),
                          hintText: 'Select place',
                          hintStyle: const TextStyle(
                              fontSize: Dimensions.fontSizeDefault,
                              color: AppColors.black1),
                          prefixIcon: const Icon(
                            CupertinoIcons.building_2_fill,
                            color: AppColors.black4,
                            size: 20,
                          ),
                          enabled: false,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppStrings.formError.tr;
                          }
                          return null;
                        },
                      ),
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    Container(
                      color: AppColors.colorPrimaryDark,
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Expanded(child: Column(
                            children: [
                              CustomTextMedium(
                                AppLocalizations.of(context).translate('tithi'),
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                              CustomTextRegular(
                                "${controller.panchangModel.response?.tithi?.number}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: 40,
                              ),
                              CustomTextMedium(
                                "${controller.panchangModel.response?.tithi?.name}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeLarge,
                              ),
                              CustomTextRegular(
                                "Start: ${controller.panchangModel.response?.tithi?.start}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                              CustomTextRegular(
                                "End: ${controller.panchangModel.response?.tithi?.end}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ],
                          )),
                          Expanded(child: Column(
                            children: [
                              CustomTextMedium(
                                "${controller.panchangModel.response?.advancedDetails?.vaara}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: 24,
                              ),
                              CustomTextMedium(
                                "${controller.panchangModel.response?.date}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                              CustomTextMedium(
                                "${controller.panchangModel.response?.rasi?.name}",
                                textAlign: TextAlign.center,
                                color: AppColors.white,
                                fontSize: Dimensions.fontSizeLarge,
                              )
                            ],
                          ))
                        ],
                      ),
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    //Timer
                    Container(
                      width: Get.width,
                        color: Colors.brown.shade400,
                        padding: const EdgeInsets.all(10),
                      child: Obx(() => CustomTextMedium(
                        controller.currentTime.value,
                        fontSize: 42,
                        color: Colors.white,
                        textAlign: TextAlign.center,
                      )),
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    //Today Panchang
                    Column(
                      children: [
                        Container(
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: AppColors.colorPrimaryLight,
                            border: Border.all(color: AppColors.appThemColorColor,width: 0.5,),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: CustomTextMedium(AppLocalizations.of(context).translate('todayPanchang'),color: Colors.black,fontSize: Dimensions.fontSizeExtraLarge,),
                        ),
                        const Gap(7),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('tithi'),color: Colors.brown,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.tithi?.name}"),
                                      CustomTextRegular("Till - ${controller.panchangModel.response?.tithi?.end}"),
                                      CustomTextRegular("Next - ${controller.panchangModel.response?.tithi?.nextTithi}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('nakshatra'),color: Colors.redAccent,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.nakshatra?.name}"),
                                      CustomTextRegular("Till - ${controller.panchangModel.response?.nakshatra?.end}"),
                                      CustomTextRegular("Next - ${controller.panchangModel.response?.nakshatra?.nextNakshatra}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('karana'),color: Colors.deepPurple.shade300,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.karana?.name}"),
                                      CustomTextRegular("Till - ${controller.panchangModel.response?.karana?.end}"),
                                      CustomTextRegular("Next - ${controller.panchangModel.response?.karana?.nextKarana}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('yoga'),color: Colors.orange.shade300,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.yoga?.name}"),
                                      CustomTextRegular("Till - ${controller.panchangModel.response?.yoga?.end}"),
                                      CustomTextRegular("Next - ${controller.panchangModel.response?.yoga?.nextYoga}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('paksha'),color: Colors.indigoAccent.shade200,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.masa?.paksha}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('ritu'),color: Colors.black54,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.masa?.ritu}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('day'),color: Colors.pinkAccent.shade200,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.vaara}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('month'),color: Colors.deepPurple.shade300,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.masa?.amantaName}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    //Sun and moon
                    Column(
                      children: [
                        Container(
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: AppColors.colorPrimaryLight,
                            border: Border.all(color: AppColors.appThemColorColor,width: 0.5,),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: CustomTextMedium(AppLocalizations.of(context).translate('sunAndMoon'),color: Colors.black,fontSize: Dimensions.fontSizeExtraLarge,),
                        ),
                        const Gap(7),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('sunRise'),color: Colors.orange.shade600,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      Row(
                                        children: [
                                          Image.asset(Images.panchangSun, width: 20),
                                          const Gap(Dimensions.gapExtraExtraSmall),
                                          CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.sunRise}"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('sunSet'),color: Colors.redAccent,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      Row(
                                        children: [
                                          Image.asset(Images.panchangSun, width: 20),
                                          const Gap(Dimensions.gapExtraExtraSmall),
                                          CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.sunSet}"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(5),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('moonRise'),color: Colors.green.shade300,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      Row(
                                        children: [
                                          Image.asset(Images.panchangMoon, width: 12),
                                          const Gap(Dimensions.gapExtraExtraSmall),
                                          CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.moonRise}"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('moonSet'),color: Colors.cyan.shade600,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      Row(
                                        children: [
                                          Image.asset(Images.panchangMoon, width: 12),
                                          const Gap(Dimensions.gapExtraExtraSmall),
                                          CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.moonSet}"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    //Hindu Month and Year
                    Column(
                      children: [
                        Container(
                          width: Get.width,
                          decoration: BoxDecoration(
                            color: AppColors.colorPrimaryLight,
                            border: Border.all(color: AppColors.appThemColorColor,width: 0.5,),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: CustomTextMedium(AppLocalizations.of(context).translate('hinduMonthAndYear'),color: Colors.black,fontSize: Dimensions.fontSizeExtraLarge,),
                        ),
                        const Gap(7),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('saka'),color: Colors.brown,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.years?.saka}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('kali'),color: Colors.redAccent,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.years?.kali}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(5),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('vikramSamvaatName'),color: Colors.blue.shade300,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaatName}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      CustomTextMedium(AppLocalizations.of(context).translate('vikramSamvaat'),color: Colors.deepPurpleAccent.shade100,fontSize: Dimensions.fontSizeExtraLarge,),
                                      const Gap(2),
                                      CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaat}"),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(Dimensions.gapDefault),
    
                    Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.colorPrimaryLight,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('nextFullMoon')),
                                    const SizedBox(width: Dimensions.gapDefault),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.nextFullMoon}"),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: Dimensions.gapDefault),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('nextNewMoon')),
                                    const SizedBox(width: Dimensions.gapDefault),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.nextNewMoon}"),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: Dimensions.gapDefault),
                                Container(
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: AppColors.appThemColorColor, width: 0.5),
                                      bottom: BorderSide(color: AppColors.appThemColorColor, width: 0.5),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      const SizedBox(height: Dimensions.gapExtraSmall),
                                      CustomTextMedium(
                                        AppLocalizations.of(context).translate('abhijitMuhurta'),
                                      ),
                                      const Gap(5),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CustomTextRegular(AppLocalizations.of(context).translate('startMuhurta')),
                                          const SizedBox(width: Dimensions.gapSmall),
                                          Expanded(child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.abhijitMuhurta?.start}")),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CustomTextRegular(AppLocalizations.of(context).translate('endMuhurta')),
                                          const SizedBox(width: Dimensions.gapSmall),
                                          Expanded(child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.abhijitMuhurta?.end}")),
                                        ],
                                      ),
                                      const SizedBox(height: Dimensions.gapExtraSmall),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: Dimensions.gapDefault),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('dishaShool')),
                                    const SizedBox(width: Dimensions.gapLarge),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.advancedDetails?.dishaShool}"),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('rahukaal')),
                                    const SizedBox(width: Dimensions.gapOverLarge),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.rahukaal}"),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('gulika')),
                                    const SizedBox(width: Dimensions.gapSizeFifty),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.gulika}"),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomTextRegular(AppLocalizations.of(context).translate('yamakanto')),
                                    const SizedBox(width: Dimensions.gapLarge),
                                    Expanded(
                                      child: CustomTextRegular("${controller.panchangModel.response?.yamakanta}"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(Dimensions.gapDefault)
    
                    // const Gap(Dimensions.gapDefault),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(vertical: 8.0),
                    //   child: Container(
                    //     decoration:  BoxDecoration(
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: Colors.grey.withOpacity(0.5),
                    //           spreadRadius: 1,
                    //           blurRadius: 2,
                    //           offset: const Offset(0, 2),
                    //         )
                    //       ],
                    //     ),
                    //     child: Column(
                    //       children: [
                    //         // CustomTableTwoRowWidget(
                    //         //     title: AppLocalizations.of(context).translate('vikramSamvaatNumber'),
                    //         //     data: "${controller.panchangModel.response?.advancedDetails?.years?.vikramSamvaatNumber}",
                    //         //     color: AppColors.colorTableRow
                    //         // ),
                    //         // CustomTableTwoRowWidget(
                    //         //     title: AppLocalizations.of(context).translate('sakaSamvaatName'),
                    //         //     data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatName}",
                    //         //     color: AppColors.colorPrimaryLight
                    //         // ),
                    //         // CustomTableTwoRowWidget(
                    //         //     title: AppLocalizations.of(context).translate('ayana'),
                    //         //     data: "${controller.panchangModel.response?.advancedDetails?.masa?.ayana}",
                    //         //     color: AppColors.colorTableRow
                    //         // ),
                    //         // CustomTableTwoRowWidget(
                    //         //     title: AppLocalizations.of(context).translate('adhikMaasa'),
                    //         //     data: "${controller.panchangModel.response?.advancedDetails?.masa?.adhikMaasa}",
                    //         //     color: AppColors.colorTableRow
                    //         // ),
                    //         // CustomTableTwoRowWidget(
                    //         //     title: AppLocalizations.of(context).translate('nakshatra'),
                    //         //     data: "${controller.panchangModel.response?.nakshatra?.name}",
                    //         //     color: AppColors.colorPrimaryLight
                    //         // ),
                    //
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    //
                    // const Gap(Dimensions.gapDefault),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('tithi'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nextTithi'),
                    //           data: "${controller.panchangModel.response?.tithi?.nextTithi}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('tithiType'),
                    //           data: "${controller.panchangModel.response?.tithi?.type}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('tithiDiety'),
                    //           data: "${controller.panchangModel.response?.tithi?.diety}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('tithiMeaning'),
                    //           data: "${controller.panchangModel.response?.tithi?.meaning}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title:AppLocalizations.of(context).translate('tithiSpecial'),
                    //           data: "${controller.panchangModel.response?.tithi?.special}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('masa'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('alternateAmantaName'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.alternateAmantaName}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('adhikMaasa'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.adhikMaasa}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('ayana'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.ayana}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('moonPhase'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.moonPhase}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('paksha'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.paksha}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('ritu'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.ritu}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('rituTamil'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.masa?.rituTamil}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('nakshatra'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatra'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.name}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraLord'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.lord}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraDiety'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.diety}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraStartTime'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.start}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraEndTime'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.end}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nextNakshatra'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.nextNakshatra}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraNumber'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.number}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraMeaning'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.meaning}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraSpecial'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.special}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nakshatraSummary'),
                    //           data: "${controller.panchangModel.response?.nakshatra?.summary}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('years'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('kaliSamvaatNumber'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.years?.kaliSamvaatNumber}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('kaliSamvaatName'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.years?.kaliSamvaatName}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('sakaSamvaatNumber'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatNumber}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('sakaSamvaatName'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.years?.sakaSamvaatName}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('yoga'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yoga'),
                    //           data: "${controller.panchangModel.response?.yoga?.name}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yogaNumber'),
                    //           data: "${controller.panchangModel.response?.yoga?.number}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yogaStartTime'),
                    //           data: "${controller.panchangModel.response?.yoga?.start}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yogaEndTime'),
                    //           data: "${controller.panchangModel.response?.yoga?.end}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('nextYoga'),
                    //           data: "${controller.panchangModel.response?.yoga?.nextYoga}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yogaMeaning'),
                    //           data: "${controller.panchangModel.response?.yoga?.meaning}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('yogaSpecial'),
                    //           data: "${controller.panchangModel.response?.yoga?.special}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    //
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('karana'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karana'),
                    //           data: "${controller.panchangModel.response?.karana?.name}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaNumber'),
                    //           data: "${controller.panchangModel.response?.karana?.number}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaLord'),
                    //           data: "${controller.panchangModel.response?.karana?.lord}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaType'),
                    //           data: "${controller.panchangModel.response?.karana?.type}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaDiety'),
                    //           data: "${controller.panchangModel.response?.karana?.diety}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaStartTime'),
                    //           data: "${controller.panchangModel.response?.karana?.start}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaEndTime'),
                    //           data: "${controller.panchangModel.response?.karana?.end}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title:  AppLocalizations.of(context).translate('nextKarana'),
                    //           data: "${controller.panchangModel.response?.karana?.nextKarana}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaSpecial'),
                    //           data: "${controller.panchangModel.response?.karana?.special}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('karanaNext'),
                    //           data: "${controller.panchangModel.response?.karana?.nextKarana}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    //
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     CustomTextMedium(AppLocalizations.of(context).translate('advancedDetails'),color: AppColors.black1,fontSize: Dimensions.fontSizeLarge,),
                    //   ],
                    // ),
                    // const Gap(Dimensions.gapDefault),
                    // Container(
                    //   decoration:  BoxDecoration(
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.5),
                    //         spreadRadius: 1,
                    //         blurRadius: 2,
                    //         offset: const Offset(0, 2),
                    //       )
                    //     ],
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('dayName'),
                    //           data: "${controller.panchangModel.response?.day?.name}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('ayanamsaName'),
                    //           data: "${controller.panchangModel.response?.ayanamsa?.name}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('moonYoginiNivas'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.moonYoginiNivas}",
                    //           color: AppColors.colorPrimaryLight
                    //       ),
                    //       CustomTableTwoRowWidget(
                    //           title: AppLocalizations.of(context).translate('ahargana'),
                    //           data: "${controller.panchangModel.response?.advancedDetails?.ahargana}",
                    //           color: AppColors.colorTableRow
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(Dimensions.gapDefault)
                  ],
                ),
              );
            } else {
              return const EmptyScreen();
            }
          },
        ),
      ),
    ),
        );
  }
  Future<void> showDatePickerDialog(
      BuildContext context, TextEditingController textController) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
      textController.text = formattedDate;
    }
  }
}
