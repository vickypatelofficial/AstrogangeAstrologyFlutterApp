import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../utils/app_strings.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../../utils/dimensions.dart';
import '../controller/kundli_controller.dart';
import '../model/data/vedic_data.dart';
import '../widget/custom_empty_screen.dart';
import '../widget/custom_table_two_row_widget.dart';
import '../widget/simmer/simmer_list_view.dart';
import '../widget/text/custom_text_medium.dart';

class KundliPlanetaryScreen extends StatelessWidget {
   final KundliData data;
   KundliPlanetaryScreen(this.data, {super.key});

   final KundliController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.getPlanets(data);
    return Obx(
          () {
        if (controller.isPlanetasLoading.value) {
          return  ListView.builder(
            itemCount: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const SimmerListView();
            },
          );
        } else if (controller.planetasModel.status == 200) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomTextMedium(AppLocalizations.of(context).translate('planetaryPossitions'),fontSize: Dimensions.fontSizeLarge,),
                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Card(
                      child:DataTable(
                        columnSpacing: 10,

                        columns: [
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('planet'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('zodiac'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('globalDegree'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('localDegree'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('nakshatra'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('singLord'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('nakshatraLord'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('zodiacLord'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('rasiNo'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('nakshatraPada'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('nakshatraNo'))),
                          DataColumn(label: CustomTextMedium(AppLocalizations.of(context).translate('house'))),

                        ],
                        rows:  [
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p0?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p0?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p0?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p0?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p0?.house}')),

                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p1?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p1?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p1?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p1?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p1?.house}')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p2?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p2?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p2?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.nakshatraLord}')),


                              DataCell(Text('${controller.planetasModel.response?.p2?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p2?.house}')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p3?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p3?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p3?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p3?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p3?.house}')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p4?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p4?.globalDegree?.toInt().toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p4?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p4?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p4?.house}')),

                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p5?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p5?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p5?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p5?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p5?.house}')),

                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p6?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p6?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p6?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p6?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p6?.house}')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p7?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p7?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p7?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p7?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p7?.house}')),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p8?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p8?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p8?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p8?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p8?.house}')),
                            ],
                          ),
                          DataRow(

                            cells: [
                              DataCell(Text('${controller.planetasModel.response?.p9?.fullName}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.zodiac}')),
                              DataCell(Text("${controller.planetasModel.response?.p9?.globalDegree?.toInt()}")),
                              DataCell(Text('${controller.planetasModel.response?.p9?.localDegree?.toInt()}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.nakshatra}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.nakshatraLord}')),

                              DataCell(Text('${controller.planetasModel.response?.p9?.zodiacLord}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.rasiNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.nakshatraPada}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.nakshatraNo}')),
                              DataCell(Text('${controller.planetasModel.response?.p9?.house}')),
                            ],
                          ),
                        ],
                        headingRowColor: WidgetStateColor.resolveWith((states) {
                          // Change the color only for the enabled state (default state)
                          return AppColors.colorPrimaryLight; // Change to any color you desire
                        }),
                      ),
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomTextMedium(AppLocalizations.of(context).translate('basicsDetails'),fontSize: Dimensions.fontSizeLarge,),
                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  Container(
                    decoration:  BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('birthDasha'),
                            data: "${controller.planetasModel.response?.birthDasa}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title:AppLocalizations.of(context).translate('currentDasa'),
                            data: "${controller.planetasModel.response?.currentDasa}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('birthDasaTime'),
                            data: "${controller.planetasModel.response?.birthDasaTime}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('currentDasaTime'),
                            data: "${controller.planetasModel.response?.currentDasaTime}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyGem'),
                            data: "${controller.planetasModel.response?.luckyGem}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyNumber'),
                            data: "${controller.planetasModel.response?.luckyNum}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyColor'),
                            data: "${controller.planetasModel.response?.luckyColors}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyLetters'),
                            data: "${controller.planetasModel.response?.luckyLetters}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('luckyNameStart'),
                            data: "${controller.planetasModel.response?.luckyNameStart}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('rasi'),
                            data: "${controller.planetasModel.response?.rasi}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nakshatraPada'),
                            data: "${controller.planetasModel.response?.nakshatraPada}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nakshatra'),
                            data: "${controller.planetasModel.response?.nakshatra}",
                            color: AppColors.colorTableRow
                        ),

                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomTextMedium(AppLocalizations.of(context).translate('panchangDetails'),fontSize: Dimensions.fontSizeLarge,),
                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  Container(
                    decoration:  BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ayanamsa'),
                            data: "${controller.planetasModel.response?.panchang?.ayanamsa}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('ayanamsaName'),
                            data: "${controller.planetasModel.response?.panchang?.ayanamsaName}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('dayOfBirth'),
                            data: "${controller.planetasModel.response?.panchang?.dayOfBirth}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('dayLord'),
                            data: "${controller.planetasModel.response?.panchang?.dayLord}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('horaLord'),
                            data: "${controller.planetasModel.response?.panchang?.horaLord}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('sunriseBirth'),
                            data: "${controller.planetasModel.response?.panchang?.sunriseAtBirth}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title:AppLocalizations.of(context).translate('sunsetBirth'),
                            data: "${controller.planetasModel.response?.panchang?.sunsetAtBirth}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('karana'),
                            data: "${controller.planetasModel.response?.panchang?.karana}",
                            color:AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('yog'),
                            data: "${controller.planetasModel.response?.panchang?.yoga}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('tithi'),
                            data: "${controller.planetasModel.response?.panchang?.tithi}",
                            color: AppColors.colorTableRow
                        ),

                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomTextMedium(AppLocalizations.of(context).translate('ghatkaChakra'),fontSize: Dimensions.fontSizeLarge,),
                    ],
                  ),
                  const Gap(Dimensions.gapDefault),
                  Container(
                    decoration:  BoxDecoration(

                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('rasi'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.rasi}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('tithi'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.tithi}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('day'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.day}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('nakshatra'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.nakshatra}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('tatva'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.tatva}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('lord'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.lord}",
                            color: AppColors.colorTableRow
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('sameSexLagna'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.sameSexLagna}",
                            color: AppColors.colorPrimaryLight
                        ),
                        CustomTableTwoRowWidget(
                            title: AppLocalizations.of(context).translate('oppositeSexLagna'),
                            data: "${controller.planetasModel.response?.ghatkaChakra?.oppositeSexLagna}",
                            color: AppColors.colorTableRow
                        ),

                      ],
                    ),
                  ),
                  const Gap(Dimensions.gapDefault),
                ],
              ),
            ),
          );
        } else {
          return const EmptyScreen();
        }
      },
    );
  }
}