import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/pandit_home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:sjdvs/screens/live_scream/astrologer/presentation/provider/astrologer_live_provider.dart';
import 'package:sjdvs/screens/live_scream/user/astrologer_live_list/presentation/provider/user_live_provider.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sjdvs/chat2/config/utils/deep_link_service.dart';

import 'package:sjdvs/chat2/di.dart' as dis;
import 'package:sjdvs/chat2/config/routes/router.dart';
import 'package:sjdvs/chat2/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:sjdvs/chat2/auth/domain/entities/user_entity.dart';
import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/chat2/features/notification/local_notifications.dart';
import 'package:sjdvs/chat2/features/videocall/pages/video_call_screen.dart';
import 'package:sjdvs/chat2/features/voicecall/presentation/cubit/voicecall_cubit.dart';
import 'package:sjdvs/firebase_options.dart';
import 'package:sjdvs/navigation_service.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:sjdvs/chat2/config/theme/theme_manager.dart';

import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/categories_qubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_cubit.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:get/get.dart';
import 'package:sjdvs/providers/api_provider.dart';
import 'package:sjdvs/providers/chat_provider.dart';
import 'package:sjdvs/providers/language_provider.dart';
import 'package:sjdvs/providers/seller_provider.dart';
import 'package:sjdvs/providers/user_provider.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/update_checkar.dart';
import 'package:sjdvs/utils/constents.dart';

double mh = 0;
double mw = 0;
double c = 0;
double k = 0;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1️⃣ Hive Initialization (before anything else that uses Hive)
  if (kIsWeb) {
    await Hive.initFlutter(); // Web safe init
  } else {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path); // Mobile/Desktop safe init
  }

  // Register Adapters
  Hive.registerAdapter(UserEntityAdapter());
  await UserEntityDataSource().init();

  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } else if (Platform.isIOS) {
    await Firebase.initializeApp();
  }

  await FirebaseMessaging.instance.subscribeToTopic('users');
  await GetStorage.init();
  await dis.init();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserLiveProvider()),
          ChangeNotifierProvider(create: (_) => AstrologerLiveProvider()),
          BlocProvider<AuthCubit>(
            create: (context) => di<AuthCubit>()..checkVersion(),
          ),
          BlocProvider<HomeCubit>(
            create: (context) => di<HomeCubit>(),
          ),
          BlocProvider<PanditHomeCubit>(
            create: (context) => di<PanditHomeCubit>(),
          ),
          BlocProvider<SkillsCubit>(
            create: (context) => di<SkillsCubit>(),
          ),
          BlocProvider<CategoriesCubit>(
            create: (context) => di<CategoriesCubit>(),
          ),
          BlocProvider<LanguageCubit>(
            create: (context) => di<LanguageCubit>(),
          ),
          BlocProvider<VoiceCallerCubit>(
            create: (context) => di<VoiceCallerCubit>(),
          ),
          BlocProvider<BalanceCubit>(
            create: (_) => di<BalanceCubit>(),
          ),
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => ChatProvider()),
          ChangeNotifierProvider(create: (_) => ApiProvider()),
          ChangeNotifierProvider(create: (_) => SellerProvider()),
          ChangeNotifierProvider<LanguageProvider>(
            create: (context) => LanguageProvider(),
          ),
        ],
        child: Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return GetMaterialApp(
              navigatorKey: NavigationService.instance.navigationKey,
              navigatorObservers: <NavigatorObserver>[
                NavigationService.instance.routeObserver
              ],
              title: 'Astro Sane',
              debugShowCheckedModeBanner: false,
              supportedLocales: const [Locale('en'), Locale('hi')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                AppLocalizations.delegate,
              ],
              locale: languageProvider.locale,
              theme: theme,
              onGenerateRoute: (settings) => generateRoute(settings),
              home: MyApp(),
            );
          },
        ),
      ),
    );
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> with WidgetsBindingObserver {
  static const platform = MethodChannel('astrosane.com/deep_link');
  String? _currentUuid;
  String currentVersion = "";

  final box = Hive.box<UserEntity>(Constants.userDb);

  UserEntity? user;

  late final FirebaseMessaging _firebaseMessaging;

  late AppLinkService _appLinkService;

  @override
  void initState() {
    super.initState();
    user = box.get(0);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final updateCompleted = await UpdateChecker.checkForUpdateOnly(context);

      if (updateCompleted) {
        await initFirebase();
        LocalNotificationService.initialize(context);
        WidgetsBinding.instance.addObserver(this);
        _appLinkService = AppLinkService(
            navigatorKey: NavigationService.instance.navigationKey);
        _appLinkService.init();
        await checkAndNavigationCallingPage();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _appLinkService.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      checkAndNavigationCallingPage();
      _appLinkService.init();
    }
  }
  //

  void _navigateToMain() async {
    if (!mounted) return;
    print('+++++++++++++++++++');
    print(user);
    if (user != null && user!.userId != null) {
      if (user!.userType == "User") {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
          (route) => false,
        );
      }
      if (user!.userType == "pandit") {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const PanditHomePage()),
          (route) => false,
        );
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const AstrologerHomePage()),
          (route) => false,
        );
      }
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
        (route) => false,
      );
    }
  }

  Future<dynamic> getCurrentCall() async {
    //check current call from pushkit if possible
    var calls = await FlutterCallkitIncoming.activeCalls();
    if (calls is List) {
      if (calls.isNotEmpty) {
        _currentUuid = calls[0]['id'];
        return calls[0];
      } else {
        _currentUuid = "";
        return null;
      }
    }
  }

  Future<void> checkAndNavigationCallingPage() async {
    var currentCall = await getCurrentCall();

    if (currentCall != null) {
      var jspnData = currentCall['extra'];
      NavigationService.instance.pushNamedIfNotCurrent(
        JoinChannelAudio.routeName,
        args: {
          "id": _currentUuid,
          'channelName': "${jspnData['channelName']}",
          'agoraToken': "${jspnData['agora_token']}",
          'isReceiverScreen': true,
          'maxDuration': 0,
        },
      );
    } else {
      _navigateToMain();
    }
  }

  Future<void> initFirebase() async {
    await Firebase.initializeApp();
    _firebaseMessaging = FirebaseMessaging.instance;

    _firebaseMessaging.getToken().then((token) {});
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
      return CustomSafeArea(
        child: Scaffold(
          backgroundColor: Color.fromARGB(255, 250, 236, 193),
          body: Center(
            child: Image.asset(
              'assets/images/logo.png',
              height: 220,
              width: 220,
            ),
          ),
        ),
      );
    });
  }
}

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  Map<String, String> _localizedStrings = {};

  Future<void> load() async {
    final String localeName = Intl.canonicalizedLocale(locale.toString());
    final Map<String, dynamic> jsonMap = await rootBundle
        .loadString('assets/i18n/app_$localeName.arb')
        .then((String value) {
      return json.decode(value);
    });
    _localizedStrings = jsonMap
        .map((String key, dynamic value) => MapEntry(key, value.toString()));
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return [
      'en',
      'hi',
    ].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
