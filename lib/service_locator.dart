import 'package:get_it/get_it.dart';

import 'data/data_base/app_database.dart';
import 'domain/bot/rule_based_bot/rule_based_bot.dart';
import 'domain/repositories/main_repository.dart';
import 'presentation/manager/home_setup_bloc/home_setup_bloc.dart';
import 'presentation/manager/sessions_bloc/sessions_bloc.dart';
import 'presentation/manager/setting_bloc/setting_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());
  sl.registerLazySingleton<MainRepository>(
    () => MainRepositoryImpl(appDatabase: sl()),
  );
  sl.registerLazySingleton<RuleBasedBot>(() => RuleBasedBot());
  // sl.registerLazySingleton<HomeBloc>(
  //   () => HomeBloc(mainRepository: sl(), settingBloc: sl(), ruleBasedBot: sl()),
  // );
  sl.registerLazySingleton<HomeSetupBloc>(
    () => HomeSetupBloc(settingBloc: sl()),
  );
  sl.registerLazySingleton<SettingBloc>(() => SettingBloc());
  sl.registerLazySingleton<SessionsBloc>(
    () => SessionsBloc(mainRepository: sl()),
  );
}
