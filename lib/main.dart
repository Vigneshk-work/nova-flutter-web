import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/core/constants/prefs.dart';
import 'package:novo_website/core/themes/theme_bloc.dart';
import 'package:novo_website/features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_off_treamt_usecase.dart';
import 'package:novo_website/features/predictions/domain/usecase/blood_sugar_chart_usecase/get_blood_sugar_on_treat_usecase.dart';
import 'package:novo_website/features/predictions/domain/usecase/weight_chart_usecase/get_weight_on_treat_usecase.dart';
import 'package:novo_website/features/predictions/domain/usecase/weight_chart_usecase/get_weight_treat_off_chart_usecase.dart';
import 'package:novo_website/features/predictions/presentation/bloc/blood_sugar_bloc/get_blood_sugar_chart_data_bloc.dart';
import 'package:novo_website/features/predictions/presentation/bloc/weight_bloc/get_weight_treat_off_chart__bloc.dart';
import 'package:novo_website/features/predictions/presentation/screens/get_started.dart';
import 'package:novo_website/features/predictions/presentation/screens/predition_quesstionnaries.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.init();
  await SharedPreferencesService().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(create: (context) => ThemeBloc()),
        BlocProvider(
            create: (context) => GetWeightChartDataBloc(
                  getWeightTreatOffChartDataUseCase:
                      di.sl<GetWeightTreatOffChartDataUseCase>(),
                  getWeightOnTreatUseCase: di.sl<GetWeightOnTreatUseCase>(),
                )),
        BlocProvider(
            create: (context) => GetBloodSugarChartDataBloc(
                getBloodSugarOffTreatmentUseCase:
                    di.sl<GetBloodSugarOffTreatmentUseCase>(),
                getBloodSugarOnTreatUseCase:
                    di.sl<GetBloodSugarOnTreatUseCase>())),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(

          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const ApolloScreen(),
      ),
    );
  }
}
