import 'package:eco_kids/core/home/home.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// CLEAN ARCH IMPORTS
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

// SCREENS
import 'features/auth/presentation/login/login_page.dart';
import 'features/auth/presentation/register/register_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // INITIALISATION DU REPOSITORY + USECASES
    final dataSource = AuthRemoteDataSourceImpl();
    final repository = AuthRepositoryImpl(dataSource);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            loginUseCase: LoginUseCase(repository),
            registerUseCase: RegisterUseCase(repository),
            getCurrentUserUseCase: GetCurrentUserUseCase(repository),
          )..loadCurrentUser(), // charge le user au démarrage
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'EcoKids',
        theme: ThemeData(
          fontFamily: 'Poppins',
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          textTheme: Theme.of(context).textTheme.apply(
            fontFamily: 'Poppins',
          ),
        ),
        initialRoute: '/register',
        routes: {
          '/register': (context) => const RegisterPage(),
          '/login': (context) => const LoginPage(),
          '/home': (context) => const HomePage(),
        },
      ),
    );
  }
}
