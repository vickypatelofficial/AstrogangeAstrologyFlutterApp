import 'package:sjdvs/chat2/auth/domain/usecases/login_pandit_usercase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sjdvs/chat2/config/services/api_client.dart';
import 'package:sjdvs/chat2/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:sjdvs/chat2/auth/data/datasources/remote/auth_remote_data_source_impl.dart';
import 'package:sjdvs/chat2/auth/data/repositories/auth_repository_impl.dart';
import 'package:sjdvs/chat2/auth/domain/repositories/auth_repository.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/create_user_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/get_latest_version_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/login_astrologer_usecase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/login_user_usercase.dart';
import 'package:sjdvs/chat2/auth/domain/usecases/sign_out_usecase.dart';

import 'package:sjdvs/chat2/auth/domain/usecases/update_profile_usecase.dart';

import 'package:sjdvs/chat2/auth/presentation/cubit/auth_cubit.dart';
import 'package:sjdvs/chat2/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:sjdvs/chat2/features/chat/data/datasources/chat_repository_data_source_impl.dart';
import 'package:sjdvs/chat2/features/chat/data/repositories/chat_repository_imple.dart';
import 'package:sjdvs/chat2/features/chat/domain/repositories/chat_repository.dart';
import 'package:sjdvs/chat2/features/chat/domain/usecases/send_msg_to_panel.dart';
import 'package:sjdvs/chat2/features/chat/domain/usecases/send_notification_usecase.dart';
import 'package:sjdvs/chat2/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/astrologer/astrologer_remote_datasource.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/astrologer/astrologer_remote_datasource_impl.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/pandit/pandit_remote_datasource.dart';
import 'package:sjdvs/chat2/features/home/data/datasources/remote/pandit/pandit_remote_datasource_impl.dart';
import 'package:sjdvs/chat2/features/home/data/repositories/astrologer_repository_impl.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/astrologer_repository.dart';
import 'package:sjdvs/chat2/features/home/domain/repositories/pandit_repository.dart.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/change_astrologer_status_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/contact_us_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_all_astrologers_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_credit_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_current_balance_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_language_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_pandit_booking_lead_usercase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_single_astrologer_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_skills_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/get_transaction_list_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/recharge_usecase.dart';
import 'package:sjdvs/chat2/features/home/domain/usecases/search_astrologer_usecase.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/balance_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/categories_qubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/language_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/pandit_home_cubit.dart';
import 'package:sjdvs/chat2/features/home/presentation/cubit/skills_cubit.dart';

import 'package:sjdvs/chat2/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:sjdvs/chat2/features/notifications/presentation/cubit/notifications_cubit.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';

// import 'package:sjdvs/chat2/features/videocall/presentation/cubit/receiver_cubit.dart';
// import 'package:sjdvs/chat2/features/videocall/presentation/cubit/video_call_cubit.dart';
import 'package:sjdvs/chat2/features/voicecall/presentation/cubit/voicecall_cubit.dart';

// import 'package:sjdvs/chat2/features/home/domain/repositories/pandit_repository.dart.dart';
// C:\Users\vicky\OneDrive\Desktop\AstrosanAstrologyFlutterApp\lib\chat2\features\home\data\repositories\pandit_repository_impl.dart

import 'package:sjdvs/chat2/features/home/data/repositories/pandit_repository_impl.dart';

final di = GetIt.instance;
Future<void> init() async {
  final auth = FirebaseAuth.instance;
  final fireStore = FirebaseFirestore.instance;
  final messaging = FirebaseMessaging.instance;
  final api = API().getDio;
  // cubit register
  //home
  di.registerFactory<HomeCubit>(() => HomeCubit(
      getAllAstrologersUseCase: di.call(),
      getSingleAstrologerUseCase: di.call(),
      getCreditUseCase: di.call(),
      contactUsUseCase: di.call(),
      searchAstrologerUseCase: di.call(),
      updateProfileUseCase: di.call(),
      changeAstrologerStatusUseCase: di.call(),
      getTansactionListUseCase: di.call()));

  di.registerFactory<PanditHomeCubit>(
      () => PanditHomeCubit(getPanditLeadUseCase: di.call()));

  //   di.registerLazySingleton<VideoCallerCubit>(() => VideoCallerCubit());

  di.registerLazySingleton(() => SkillsCubit(di.call()));

  di.registerLazySingleton(() => LanguageCubit(di.call()));
  di.registerFactory<GetSkillsUseCase>(() => GetSkillsUseCase(di.call()));

  di.registerFactory<GetLanguagesUseCase>(() => GetLanguagesUseCase(di.call()));

  di.registerLazySingleton(() => CategoriesCubit(di.call()));
  di.registerFactory<GetCategoriesUseCase>(
      () => GetCategoriesUseCase(di.call()));

  di.registerFactory<BalanceCubit>(() => BalanceCubit(
      getCurrentBalanceUseCase: di.call(), rechargeUseCase: di.call()));
  //auth
  di.registerFactory<AuthCubit>(() => AuthCubit(
      getLatestVersion: di.call(),
      loginAstrologerUserCase: di.call(),
      signOutUseCase: di.call(),
      loginUserUseCase: di.call(),
      createUserUseCase: di.call(),
      verifyOtpUseCase: di.call(),
      loginPanditUseCase: di.call()));
  di.registerFactory<ChatCubit>(() => ChatCubit(
      sendNotificationUseCase: di.call(),
      sendMessageToPanelUseCase: di.call()));

  di.registerFactory<NotificationsCubit>(() => NotificationsCubit(
        di.call(),
      ));

  //use case register
  //home
  di.registerLazySingleton<GetAllAstrologersUseCase>(
      () => GetAllAstrologersUseCase(di.call()));
  di.registerLazySingleton<GetSingleAstrologerUseCase>(
      () => GetSingleAstrologerUseCase(di.call()));
  di.registerLazySingleton<GetTansactionListUseCase>(
      () => GetTansactionListUseCase(repository: di.call()));

  di.registerLazySingleton<GetPanditBookingLeadListUseCase>(
      () => GetPanditBookingLeadListUseCase(repository: di.call()));

  di.registerLazySingleton<GetCreditUseCase>(() => GetCreditUseCase(di.call()));
  di.registerLazySingleton<UpdateProfileUseCase>(
      () => UpdateProfileUseCase(repository: di.call()));
  di.registerLazySingleton<ChangeAstrologerStatusUseCase>(
      () => ChangeAstrologerStatusUseCase(repository: di.call()));
  di.registerLazySingleton<GetNotifications>(
      () => GetNotifications(notificationsRepository: di.call()));

  //auth
  di.registerLazySingleton<LoginUserUseCase>(() => LoginUserUseCase(di.call()));
  di.registerLazySingleton<VerifyOtpUseCase>(() => VerifyOtpUseCase(di.call()));
  di.registerLazySingleton<CreateUserUseCase>(
      () => CreateUserUseCase(di.call()));
  di.registerLazySingleton<SignOutUseCase>(
      () => SignOutUseCase(repository: di.call()));
  di.registerLazySingleton<LoginAstrologerUserCase>(
      () => LoginAstrologerUserCase(di.call()));
  di.registerLazySingleton<LoginPanditUseCase>(
      () => LoginPanditUseCase(di.call()));
  di.registerLazySingleton<SendNotificationUseCase>(
      () => SendNotificationUseCase(repository: di.call()));

  di.registerLazySingleton<GetCurrentBalanceUseCase>(
      () => GetCurrentBalanceUseCase(di.call()));
  di.registerLazySingleton<ContactUsUseCase>(() => ContactUsUseCase(di.call()));
  di.registerLazySingleton<RechargeUseCase>(
      () => RechargeUseCase(repository: di.call()));
  di.registerLazySingleton<SearchAstrologerUseCase>(
      () => SearchAstrologerUseCase(repository: di.call()));
  di.registerLazySingleton<SendMessageToPanelUseCase>(
      () => SendMessageToPanelUseCase(di.call()));

  //repository
  //home
  di.registerLazySingleton<AstrologerRepository>(
      () => AstrologerRepositoryImpl(di.call()));
  //pandit home
  di.registerLazySingleton<PanditRepository>(
      () => PanditRepositoryImpl(di.call()));

  di.registerLazySingleton<AstrologerRemoteDataSource>(
      () => AstrologerRemoteDataSourceImpl());

  di.registerLazySingleton<PanditRemoteDataSource>(
    () => PanditRemoteDataSourceImpl(),
  );

  // di.registerLazySingleton<NotificationsRepository>(
  //     () => NotificationsRepositoryImpl(source: di.call()));
  // di.registerLazySingleton<NotificationsRepositorySource>(
  //     () => NotificationsRepositorySourceImpl(dio: di.call()));
  //auth
  di.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(di.call()));
  di.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(
      auth: di.call(), fireStore: di.call(), messaging: di.call()));
  di.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(di.call()));
  di.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(di.call()));

  di.registerLazySingleton<GetLatestVersion>(() => GetLatestVersion(di.call()));
  di.registerFactory<VoiceCallerCubit>(() => VoiceCallerCubit());

  di.registerLazySingleton(() => auth);
  di.registerLazySingleton(() => API());
  di.registerLazySingleton(() => api);
  di.registerLazySingleton(() => fireStore);
  di.registerLazySingleton(() => messaging);
}
