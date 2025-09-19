import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:novo_website/core/constants/prefs.dart';
import 'package:novo_website/features/predictions/data/datasource/remote_data_source/predictions_data_source.dart';
import 'package:novo_website/features/predictions/domain/repo/prediction_repo.dart';

import 'core/networks/dio.dart';
import 'core/utils/navigation_service.dart';
import 'features/predictions/data/repo/prediction_repository_impl.dart';
import 'features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_off_treamt_usecase.dart';
import 'features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_on_treat_usecase.dart';
import 'features/predictions/domain/usecase/weight_chart_usecase/get_weight_on_treat_usecase.dart';
import 'features/predictions/domain/usecase/weight_chart_usecase/get_weight_treat_off_chart_usecase.dart';
import 'features/predictions/presentation/bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
import 'features/predictions/presentation/bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Register Dio
  sl.registerLazySingleton(() => Dio());
  sl.registerSingleton<NavigationService>(NavigationService());
  sl.registerLazySingleton<DioClient>(() => DioClient(
      sl<Dio>(), sl<NavigationService>())); // Ensure DioClient is registered
  sl.registerLazySingleton<SharedPreferencesService>(
      () => SharedPreferencesService());

// Register datasources

  sl.registerLazySingleton<PredictionsDataSource>(
      () => PredictionsDataSourceImpl(sl()));

  // Register repositories

  sl.registerLazySingleton<PredictionRepo>(
      () => PredictionRepositoryImpl(sl()));

  // Register use cases
  // sl.registerLazySingleton(() => GetUser(sl<UserRepositoryImpl>()));

  sl.registerLazySingleton(() => GetWeightTreatOffChartDataUseCase(
        predictionRepo: sl<PredictionRepo>(),
      ));
  sl.registerLazySingleton(() => GetBloodSugarOnTreatUseCase(
        predictionRepo: sl<PredictionRepo>(),
      ));

  sl.registerLazySingleton(() => GetBloodSugarOffTreatmentUseCase(
        predictionRepo: sl<PredictionRepo>(),
      ));
  sl.registerLazySingleton(() => GetWeightOnTreatUseCase(
        predictionRepo: sl<PredictionRepo>(),
      ));

  sl.registerFactory<GetWeightChartDataBloc>(
    () => GetWeightChartDataBloc(
      getWeightTreatOffChartDataUseCase: sl(),
      getWeightOnTreatUseCase: sl(),
    ),
  );

  sl.registerFactory<GetBloodSugarChartDataBloc>(
    () => GetBloodSugarChartDataBloc(
        getBloodSugarOffTreatmentUseCase: sl(),
        getBloodSugarOnTreatUseCase: sl()),
  );
}
