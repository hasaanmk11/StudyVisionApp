import 'package:app/core/constants/gemini_end_point.dart';
import 'package:app/core/constants/gemini_key.dart';
import 'package:app/core/firebase/cubit/check_activate_cubit.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/auth/data/datasources/uth_remote_data_source.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:app/features/auth/domain/usecases/login.dart';
import 'package:app/features/auth/domain/usecases/sign_up.dart';
import 'package:app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:app/features/auth/presentation/bloc/signin/auth_bloc.dart';
import 'package:app/features/auth/presentation/pages/login_page.dart';
import 'package:app/features/auth/presentation/pages/sign_up_page.dart';
import 'package:app/features/chat_bot/data/datasources/chat_api_service.dart';
import 'package:app/features/chat_bot/data/repositories/chat_repository_impl.dart';
import 'package:app/features/chat_bot/domain/usecases/send_message_usecase.dart';
import 'package:app/features/chat_bot/presentation/bloc/chat_bot_bloc.dart';
import 'package:app/features/chat_screen/data/datasource/get_user_message_datasource.dart';
import 'package:app/features/chat_screen/data/datasource/send_message_datasource.dart';
import 'package:app/features/chat_screen/data/datasource/send_voice_message_repo_impl.dart';
import 'package:app/features/chat_screen/data/datasource/user_chats_datasourse.dart';
import 'package:app/features/chat_screen/data/repository/get_user_message_repo_imp.dart';
import 'package:app/features/chat_screen/data/repository/repo.dart';
import 'package:app/features/chat_screen/data/repository/send_chat_rep.dart';
import 'package:app/features/chat_screen/data/services/cloudinary_service.dart';
import 'package:app/features/chat_screen/domain/usecase/get_user_chat_message.dart';
import 'package:app/features/chat_screen/domain/usecase/get_user_chat_usecase.dart';
import 'package:app/features/chat_screen/domain/usecase/send_message.dart';
import 'package:app/features/chat_screen/domain/usecase/send_voice_usecase.dart';
import 'package:app/features/chat_screen/presentation/bloc/bloc/user_chat_bloc.dart';
import 'package:app/features/chat_screen/presentation/bloc/get_message_bloc/bloc/get_message_bloc.dart';
import 'package:app/features/chat_screen/presentation/bloc/user_chat_bloc/bloc/user_chat_bloc_bloc.dart';
import 'package:app/features/chat_screen/presentation/bloc/voice_message/bloc/voice_message_bloc_bloc.dart';
import 'package:app/features/chat_screen/presentation/cubits/cubit/message_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/last_message_cubit/cubit/last_message_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/pick_images/cubit/pick_image_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/recording/cubit/recording_cubit.dart';
import 'package:app/features/create_room/data/datasource/room_remote_datasource.dart';
import 'package:app/features/create_room/data/repositories/study_room_repository.dart';
import 'package:app/features/create_room/domain/usecases/create_room.dart';
import 'package:app/features/create_room/presentation/cubit/cubit/get_image_cubit.dart';
import 'package:app/features/create_room/presentation/cubit/cubit/schedule_meet_cubit.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_bloc.dart';
import 'package:app/features/home/data/datasources/get_trending_room_datasource.dart';
import 'package:app/features/home/data/datasources/recent_activity_repo_datasource.dart';
import 'package:app/features/home/data/datasources/user_info_data_souce.dart';
import 'package:app/features/home/data/repositries/get_trending_room.dart';
import 'package:app/features/home/data/repositries/get_user_repo.dart';
import 'package:app/features/home/data/repositries/recent_activity_repo_imp.dart';
import 'package:app/features/home/domain/usecases/get_trending_usecase.dart';
import 'package:app/features/home/domain/usecases/recent_activity_usecase.dart';
import 'package:app/features/home/domain/usecases/user_info.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/bloc/trending_room_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/recent_activity_bloc/bloc/recent_activity_bloc.dart';

import 'package:app/features/home/presentation/pages/profilescreen/bloc/profile_bloc_bloc.dart';
import 'package:app/features/home/presentation/pages/homescreen/home_screen.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/cretaed_rooms_cubit/cubit/created_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/get_bg_image/cubit/get_chat_bg_cubit_cubit.dart';

import 'package:app/features/home/presentation/pages/profilescreen/cubits/total_joined_room/cubit/total_joined_room_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/upload_image_bg/cubit/upload_image_cubit.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';
import 'package:app/features/join_room/presentation/cubit/join_room_cubit.dart';
import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';

import 'package:app/features/room_call/data/datasources/chat_remote_data_source.dart';
import 'package:app/features/room_call/data/datasources/video-call_datasource.dart';

import 'package:app/features/room_call/data/repositories/chat_repository_impl.dart';
import 'package:app/features/room_call/data/repositories/video_call_repo_imp.dart';

import 'package:app/features/room_call/domain/usecases/get_message.dart';

import 'package:app/features/room_call/domain/usecases/send_message.dart';

import 'package:app/features/room_call/presentation/bloc/video_call_chat_bloc.dart';
import 'package:app/features/room_call/presentation/controllers/cubit/record_room_cubit.dart';
import 'package:app/features/room_call/presentation/controllers/room_cubits/cubit/rooms_cubit_cubit.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_bloc.dart';
import 'package:app/features/splash/presentation/splash_page.dart';
import 'package:app/features/study_materials/data/datasource/send_material_datasource.dart';
import 'package:app/features/study_materials/data/repos/send_material_repos_imp.dart';
import 'package:app/features/study_materials/domain/usescase/get_materials.dart';
import 'package:app/features/study_materials/domain/usescase/send_materials.dart';
import 'package:app/features/study_materials/presentation/blocs/bloc/bloc_bloc.dart';
import 'package:app/features/study_materials/presentation/blocs/get_materials/bloc/get_materials_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyApp extends StatelessWidget {
  static final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  MyApp({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final remoteDataSource = AuthRemoteDataSourceImpl();

    final authRepository = AuthRepositoryImpl(remoteDataSource);

    final signUpUsecase = Signup(authRepository);
    final loginusecase = Login(authRepository);
    final userRemoteDataSourceImpl = UserRemoteDataSourceImpl();
    final getUserRepoImp = GetUserRepoImp(userRemoteDataSourceImpl);
    final userInfo = UserInfo(getUserRepoImp);
    // video call repo
    final chatRemoteDataSource =
        ChatRemoteDataSource(FirebaseFirestore.instance);
    final chatRepository = ChatRepositoryImpl(chatRemoteDataSource);
    final getMessagesUseCase = GetMessages(chatRepository);
    final sendMessage = SendMessage(chatRepository);
    // carete room repo
    final RoomRemoteDataSourceImpl CreateRoomremoteDataSource =
        RoomRemoteDataSourceImpl(FireStore.fireStore);
    final RoomRepositoryImpl repository =
        RoomRepositoryImpl(CreateRoomremoteDataSource);
    final CreateRoomUseCase createRoomUseCase = CreateRoomUseCase(repository);
    // video call repo
    final videoCallRemoteDataSource = VideoCallRemoteDataSource(context);
    final videoCallRepository =
        VideoCallRepositoryImpl(videoCallRemoteDataSource);
    // user_chat_repos

// user_chat_repos
    final userChatsDatasourse = UserChatsDatasourceImp();
    final getUserChatRepoImp = GetUserChatRepoImp(userChatsDatasourse);
    final getUserChatUsecase = GetUserChatUsecase(getUserChatRepoImp);
    // user_chat_message_repos
    // user_chat_message_repos
    final sendMessageDatasourceImpl = SendMessageDatasourceImpl();
    final sendChatRep = SendChatRep(sendMessageDatasourceImpl);
    final sendMessageUsecase = SendChatMessage(sendChatRep);
    // get_message_repos
    // get_user_message_repos
    final getUserMessageDatasourceImpl = GetUserMessageDatasourceImpl();
    final getUserMessageRepoImpl =
        GetUserMessageRepoImpl(getUserMessageDatasourceImpl);
    final getUserMessageUsecase = GetUserMessage(getUserMessageRepoImpl);
    // voice_chat_repos
    final cloudinary = CloudinaryService();

    // ✅ Create Voice Message Repo and Usecase
    final sendVoiceRepo = SendVoiceMessageRepoImpl(cloudinary);
    final sendVoiceUsecase = SendVoiceUsecase(sendVoiceRepo);
    //
    final chatApiService = ChatBotApiService(
      apiKey: GeminiKey.geminiKey,
      modelEndpoint: GeminiEndPoint.geminiEndPoint,
    );
// chatBotRepos
    final chatBotRepository = ChatBotRepositoryImpl(chatApiService);

    final sendBotMessageUseCase = SendBotMessageUseCase(chatBotRepository);
    //study_material repos

    final sendMaterialDatasource = SendMaterialDatasource();

    final sendMaterialRepo = SendMaterialReposImp(sendMaterialDatasource);
    final sendMaterialUsecase = SendMaterials(sendMaterialRepo);
    // get_meterial
    final getMaterialsUsecase = GetMaterials(sendMaterialRepo);
    // trending rooms
    final trendingRoomRemoteDataSource =
        TrendingRoomRemoteDataSourceImpl(FirebaseFirestore.instance);

    final trendingRoomRepository =
        TrendingRoomRepoImpl(trendingRoomRemoteDataSource);

    final getPublicRoomsUseCase = GetPublicRooms(trendingRoomRepository);
    //
    final recentActivityDatasource = RecentMessagesRemoteDataSourceImpl();

    final recentActivityRepo = RecentMessagesRepoImpl(recentActivityDatasource);

    final getRecentMessages = GetRecentMessages(recentActivityRepo);

    return MultiBlocProvider(
      providers: [
        BlocProvider<RecentActivityBloc>(
          create: (context) => RecentActivityBloc(getRecentMessages),
        ),
        BlocProvider<CreatedRoomCubit>(
          create: (context) => CreatedRoomCubit(),
        ),
        BlocProvider<LastMessageCubit>(
          create: (context) => LastMessageCubit(),
        ),
        BlocProvider<UploadImageCubit>(
          create: (context) => UploadImageCubit(),
        ),
        BlocProvider<TotalJoinedRoomCubit>(
          create: (context) => TotalJoinedRoomCubit(),
        ),
        BlocProvider<TrendingRoomBlocBloc>(
          create: (context) => TrendingRoomBlocBloc(getPublicRoomsUseCase),
        ),
        BlocProvider<GetChatBgCubitCubit>(
          create: (context) => GetChatBgCubitCubit(),
        ),
        BlocProvider<RoomsCubitCubit>(
          create: (context) => RoomsCubitCubit(),
        ),
        BlocProvider<AuthBloc>(create: (context) => AuthBloc(signUpUsecase)),
        BlocProvider<LoginBloc>(create: (context) => LoginBloc(loginusecase)),
        BlocProvider<ProfileBlocBloc>(
          create: (context) => ProfileBlocBloc(userInfo),
        ),
        BlocProvider<VideoCallChatBloc>(
          create: (context) =>
              VideoCallChatBloc(sendMessage, getMessagesUseCase),
        ),
        BlocProvider<CreateRoomBlocBloc>(
            create: (context) => CreateRoomBlocBloc(createRoomUseCase)),
        BlocProvider<VideCallBloc>(
            create: (context) => VideCallBloc(videoCallRemoteDataSource)),
        BlocProvider<UserChatBloc>(
            create: (context) => UserChatBloc(getUserChatUsecase)),
        BlocProvider<UserChatBlocBloc>(
            create: (context) => UserChatBlocBloc(sendMessageUsecase)),
        BlocProvider<GetMessageBloc>(
            create: (context) => GetMessageBloc(getUserMessageUsecase)),
        BlocProvider<MessageCubit>(
          create: (context) => MessageCubit(),
        ),
        BlocProvider<VoiceMessageBlocBloc>(
          create: (context) => VoiceMessageBlocBloc(sendVoiceUsecase),
        ),
        BlocProvider<PickImageCubit>(
          create: (context) => PickImageCubit(),
        ),
        BlocProvider<RecordingCubit>(
          create: (context) => RecordingCubit(),
        ),
        BlocProvider<JoinRoomCubit>(
          create: (context) => JoinRoomCubit(),
        ),
        BlocProvider<ScheduleMeetCubit>(
          create: (context) => ScheduleMeetCubit(),
        ),
        BlocProvider<MeetingNotificationCubit>(
          create: (context) =>
              MeetingNotificationCubit(GetCurrentUserId.currentUserId),
        ),
        BlocProvider<ChatBloc>(
          create: (context) =>
              ChatBloc(sendMessageUseCase: sendBotMessageUseCase),
        ),
        BlocProvider<SendMaterialBloc>(
          create: (context) => SendMaterialBloc(sendMaterialUsecase),
        ),
        BlocProvider<CheckActivateCubit>(
          create: (context) => CheckActivateCubit()..fetchUserStatus(),
        ),
        BlocProvider<GetMaterialsBloc>(
          create: (context) => GetMaterialsBloc(getMaterialsUsecase),
        ),
        BlocProvider<GetImageCubit>(
          create: (context) => GetImageCubit(),
        ),
        BlocProvider<RecordRoomCubit>(
          create: (context) => RecordRoomCubit(),
        )
      ],
      child: MaterialApp(
        scaffoldMessengerKey: rootScaffoldMessengerKey,
        title: 'StudyVision',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.black,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        home: const SplashPage(),
        routes: {
          "/splash": (context) => const SplashPage(),
          "/signup": (context) => const SignupPage(),
          "/login": (context) => const LoginPage(),
          "/home": (context) => const HomeScreen(),
          "/profile": (context) => const ProfileScreen(),
        },
      ),
    );
  }
}
