import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';

import '../../service_locator.dart';
import '../presentation/manager/home_setup_bloc/home_setup_bloc.dart';
import '../presentation/manager/sessions_bloc/sessions_bloc.dart';
import '../presentation/manager/setting_bloc/setting_bloc.dart';

final class AppBlocProviders {
  static List<SingleChildWidget> get items => [
    BlocProvider<SettingBloc>(create: (context) => sl<SettingBloc>()),
    // BlocProvider<HomeBloc>(
    //   create: (context) => sl<HomeBloc>()..add(LoadHomeEvent()),
    // ),
    BlocProvider(
      create: (context) => sl<HomeSetupBloc>()..add(LoadHomeSetupEvent()),
    ),
    BlocProvider(create: (context) => sl<SessionsBloc>()),
  ];
}
