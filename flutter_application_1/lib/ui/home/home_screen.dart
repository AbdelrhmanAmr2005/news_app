import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/app_language_provider.dart';
import 'package:flutter_application_1/providers/app_theme_provider.dart';
import 'package:flutter_application_1/ui/home/Theme_bottom_sheet.dart';
import 'package:flutter_application_1/ui/home/category_details/category_details.dart';
import 'package:flutter_application_1/ui/home/language_bottom_sheet.dart';
import 'package:flutter_application_1/utils/app_colors.dart';
import 'package:flutter_application_1/utils/app_routes.dart';
import 'package:flutter_application_1/utils/app_styles.dart';
import 'package:flutter_application_1/utils/app_theme.dart';
import 'package:flutter_application_1/utils/assets_manager.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.general,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.white),
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.news_app,
                  style: AppStyles.bold24Black,
                ),
              ),
            ),

            Column(
              children: [
                ListTile(
                  minLeadingWidth: 10,
                  tileColor: AppColors.blackColor,
                  leading: IconButton(
                    onPressed: () {},
                    icon: Image.asset(AssetsManager.iconHome),
                  ),
                  title: Text(
                    AppLocalizations.of(context)!.go_to_home,
                    style: AppStyles.bold20Wihte,
                  ),
                  horizontalTitleGap: 0,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.homeRouteName);
                  },
                ),

                Divider(
                  color: AppColors.whiteColor,
                  thickness: 1,
                  height: 0,
                  indent: 16,
                  endIndent: 16,
                ),
                SizedBox(
                  height: height * 0.01,
                  child: Container(color: AppColors.blackColor),
                ), 

                // language
                ListTile(
                  tileColor: AppColors.blackColor,
                  leading: IconButton(
                    onPressed: () {},
                    icon: Image.asset(AssetsManager.iconLanguage),
                  ),
                  title: Text(
                    AppLocalizations.of(context)!.language,
                    style: AppStyles.bold20Wihte,
                  ),
                  horizontalTitleGap: 0,
                ),
                Container(
                  color: AppColors.blackColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    child: Container(
                      margin: EdgeInsets.only(
                        bottom: 25,
                        top: 5
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.01,
                        vertical: height * 0.01,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.whiteColor,
                          width: 2,
                        ),
                      ),
                      child: Container(
                        color: AppColors.blackColor,
                        child: InkWell(
                          onTap: () {
                            showLanguageBottomSheet(context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                languageProvider.appLanguage =='en'?
                                AppLocalizations.of(context)!.english:
                                AppLocalizations.of(context)!.arabic,
                                style: AppStyles.bold20Wihte,
                              ),
                              Icon(
                                Icons.arrow_drop_down_outlined,
                                size: 35,
                                color: AppColors.whiteColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Divider(
                  color: AppColors.whiteColor,
                  thickness: 1,
                  height: 0,
                  indent: 16,
                  endIndent: 16,
                ),
                SizedBox(
                  height: height * 0.01,
                  child: Container(color: AppColors.blackColor),
                ),

                // Theme
                ListTile(
                  tileColor: AppColors.blackColor,
                  leading: IconButton(
                    onPressed: () {},
                    icon: Image.asset(AssetsManager.iconTheme),
                  ),
                  title: Text(
                    AppLocalizations.of(context)!.theme,
                    style: AppStyles.bold20Wihte,
                  ),
                  horizontalTitleGap: 0,
                  onTap: () {
                    // الكود الخاص بفتح قائمة تغيير اللغة
                  },
                ),
                Container(
                  color: AppColors.blackColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    child: Container(
                      margin: EdgeInsets.only(
                        bottom: 25,
                        top: 5
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.01,
                        vertical: height * 0.01,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.whiteColor,
                          width: 2,
                        ),
                      ),
                      child: Container(
                        color: AppColors.blackColor,
                        child: InkWell(
                          onTap: () {
                            showThemeBottomSheet(context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                themeProvider.appTheme == ThemeMode.dark ?
                                AppLocalizations.of(context)!.dark:
                                AppLocalizations.of(context)!.light
                                ,style: AppStyles.bold20Wihte
                              ),
                              Icon(
                                Icons.arrow_drop_down_outlined,
                                size: 35,
                                color: AppColors.whiteColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(height: height * 0.6, color: AppColors.blackColor),
          ],
        ),
      ),
      body: CategoryDetails(),
    );
  }

  void showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }
  void showThemeBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ThemeBottomSheet(),
    );
  }
}
