import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/pandit_home.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'package:sjdvs/chat2/di.dart';
import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/auth/presentation/pages/login_page.dart';
import 'package:sjdvs/chat2/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_list_layout.dart';
import 'package:sjdvs/chat2/features/chat/presentation/pages/chat_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_detail_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_home.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/astrologer_list.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/home_page.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/payment_screen.dart';
import 'package:sjdvs/chat2/features/home/presentation/pages/search_astrologer.dart';
import 'package:sjdvs/chat2/features/notifications/admin_notification/notification_admin.dart';
import 'package:sjdvs/chat2/features/videocall/pages/video_call_screen.dart';

import 'package:sjdvs/main.dart';
import 'package:sjdvs/screens/auth/forgot_password_screen.dart';
import 'package:sjdvs/screens/auth/puja_booking_form.dart';

import 'package:sjdvs/screens/auth/signup_screen.dart';
import 'package:sjdvs/screens/detail/detail_screen.dart';
import 'package:sjdvs/screens/home_screen.dart';
import 'package:sjdvs/screens/other/enquiry_screen.dart';
import 'package:sjdvs/screens/other/handmade_kundli.dart';
import 'package:sjdvs/screens/pandit/pandit_registration.dart';
import 'package:sjdvs/screens/product/product_detail_screen.dart';
import 'package:sjdvs/screens/seller/seller_dashboard.dart';
import 'package:sjdvs/screens/seller/seller_login.dart';
import 'package:sjdvs/screens/seller/seller_registration.dart';
import 'package:sjdvs/screens/spalsh_screen.dart';
import 'package:sjdvs/utils/constents.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  final args = settings.arguments;

  Route<dynamic> router(Widget w) {
    return MaterialWithModalsPageRoute(builder: (_) => w, settings: settings);
  }

  switch (settings.name) {
    case LoginPage.routeName:
      return router(BlocProvider<AuthCubit>(
          create: (context) => di.call(), child: const LoginPage()));
    case HomePage.routeName:
      return router(MultiBlocProvider(providers: [
        BlocProvider<AuthCubit>(create: (context) => di.call()),
        BlocProvider<HomeCubit>(create: (context) => di.call()),
        BlocProvider<BalanceCubit>(create: (context) => di.call()),
      ], child: const HomePage()));

    case AstrologerList.routeName:
      return router(MultiBlocProvider(providers: [
        BlocProvider<HomeCubit>(create: (context) => di.call()),
      ], child: const AstrologerList()));
    case ChatPage.routeName:
      return router(BlocProvider<ChatCubit>(
        create: (context) => di.call(),
        child: ChatPage(
          isHistory: args is Map ? args["history"] : null,
          room: args is Map ? args["room"] : null,
          astrologer: args is Map ? args["astrologer"] : null,
          maxDuration: args is Map ? args["maxDuration"] : null,
        ),
      ));
    case ChatListLayout.routeName:
      return router(ChatListLayout(
        isUser: args as bool,
      ));
    case AstrologerHomePage.routeName:
      return router(MultiBlocProvider(providers: [
        BlocProvider<HomeCubit>(create: (context) => di.call()),
        BlocProvider<AuthCubit>(create: (context) => di.call()),
      ], child: const AstrologerHomePage()));

    case PanditHomePage.routeName:
      return router(MultiBlocProvider(providers: [
        BlocProvider<HomeCubit>(create: (context) => di.call()),
        BlocProvider<AuthCubit>(create: (context) => di.call()),
      ], child: const PanditHomePage()));

    case AstrologerDetailPage.routeName:
      return router(MultiBlocProvider(
        providers: [
          BlocProvider<HomeCubit>(create: (context) => di.call()),
          BlocProvider<BalanceCubit>(create: (context) => di.call()),
        ],
        child: AstrologerDetailPage(
          id: args as String,
        ),
      ));
    case PaymentScreen.routeName:
      return router(
        MultiBlocProvider(providers: [
          BlocProvider<HomeCubit>(create: (context) => di.call()),
          BlocProvider<BalanceCubit>(create: (context) => di.call()),
        ], child: const PaymentScreen()),
      );

    case NotificationScreenExa.routeName:
      return MaterialPageRoute(builder: (_) => const NotificationScreenExa());
    case SearchScreen.routeName:
      return MaterialPageRoute(builder: (_) => const SearchScreen());

    case '/pandit_registration':
      return MaterialPageRoute(builder: (_) => const PanditRegistrationForm());

    case '/book_pandit':
      return MaterialPageRoute(builder: (_) => const PujaBookingForm());

    case '/puja-detail':
      return MaterialPageRoute(
        builder: (_) => DetailScreen(
          isPuja: true,
          title: (args as Map?)?['title'] ?? 'Puja',
          api: 'puja?slug=${(args as Map?)?['slug'] ?? ''}',
        ),
      );

    case '/product-detail':
      return MaterialPageRoute(
        builder: (_) => ProductDetailScreen(
          title: (args as Map?)?['title'] ?? 'Product',
          api: "${Constants.products}?slug=${(args as Map?)?['slug'] ?? ''}",
        ),
      );

    case SellerDashboardScreen.routeName:
      return MaterialPageRoute(builder: (_) => SellerDashboardScreen());

    case SellerLoginPage.routeName:
      return MaterialPageRoute(builder: (_) => const SellerLoginPage());

    case SellerSignupScreen.routeName:
      return MaterialPageRoute(
          builder: (_) => SellerSignupScreen(
                isUpdate: false,
              ));

    case '/splash':
      return MaterialPageRoute(builder: (_) => const SplashScreen());

    case '/':
      // Ensure to have a BuildContext available to pass to DeepLinkService
      return MaterialPageRoute(
        builder: (context) {
          return const MyApp();
        },
      );

    case '/kundli':
      // Ensure to have a BuildContext available to pass to DeepLinkService
      return MaterialPageRoute(
        builder: (context) {
          return const HandMadeKundliScreen(
            argu: null,
          );
        },
      );

    case HomeScreen.routeName:
      return MaterialPageRoute(builder: (_) => HomeScreen());

    case JoinChannelAudio.routeName:
      return MaterialPageRoute(
          builder: (_) => JoinChannelAudio(
                isReceiverScreen: args is Map ? args["isReceiverScreen"] : null,
                maxDuration: args is Map ? args["maxDuration"] : null,
                channelName: args is Map ? args["channelName"] : null,
                agoraToken: args is Map ? args["agoraToken"] : null,
              ));

    case '/forgot-password':
      return MaterialPageRoute(
          builder: (_) => const ForgotPasswordScreen(
                isSeller: false,
              ));

    case '/signup':
      return MaterialPageRoute(builder: (_) => SignupScreen());
    case '/enquiry':
      return MaterialPageRoute(
          builder: (_) => EnquiryForm(
                argu: args!,
              ));
    case '/hand_made_kundali':
      return MaterialPageRoute(
          builder: (_) => HandMadeKundliScreen(
                argu: args!,
              ));
    default:
      return CupertinoPageRoute(
          settings: settings,
          builder: (_) => CustomSafeArea(
                child: Scaffold(
                  appBar: AppBar(),
                  body: const Center(
                    child: Text('Screen does not exist!'),
                  ),
                ),
              ));
  }
}
