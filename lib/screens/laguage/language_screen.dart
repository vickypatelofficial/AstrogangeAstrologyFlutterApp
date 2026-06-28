import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:restart_app/restart_app.dart';
import 'package:sjdvs/main.dart';
import 'package:sjdvs/providers/language_provider.dart';
import 'package:sjdvs/utils/app_colors.dart';
import 'package:sjdvs/utils/app_text_styles.dart';

import 'package:sjdvs/utils/constents.dart';

class LanguageScreen extends StatefulWidget {
  @override
  _LanguageScreenState createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final _formKey = GlobalKey<FormState>();
  String? lang;

  void _changeLanguage(String? selectedLang) async {
    String newLang;
    switch (selectedLang) {
      case "English":
        newLang = "en";
        break;
      case "Hindi":
        newLang = "hi";
        break;
      default:
        newLang = "en";
        break;
    }

    Constants.box.write('selectedLanguage', newLang);
    Provider.of<LanguageProvider>(context, listen: false).setLocale(newLang);
  }

  @override
  Widget build(BuildContext context) {
    return CustomSafeArea(
        child: Scaffold(
      backgroundColor: Color.fromARGB(255, 250, 236, 193),
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).translate('change_language_title'),
        ),
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.appThemColorColor,
        titleTextStyle:
            AppTextStyle.headingStyle.copyWith(color: AppColors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Image.asset(
                'assets/images/logo.png',
                height: 150,
                width: 150,
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: Constants.box.read("selectedLanguage") == "hi"
                    ? Constants.supportedLanguages[1]
                    : Constants.supportedLanguages[0],
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  labelText: AppLocalizations.of(context)
                      .translate('select_language_label'),
                  labelStyle: AppTextStyle.subtitleStyle
                      .copyWith(color: AppColors.appThemColorColor),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  isDense: true,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.appThemColorColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: Constants.supportedLanguages.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child:
                        Text(AppLocalizations.of(context).translate('$value')),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    lang = newValue.toString();
                    _changeLanguage(lang);
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Restart.restartApp();
                },
                child: Text(AppLocalizations.of(context)
                    .translate('choose_language_button')),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
