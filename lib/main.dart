import 'package:fin_meats/features/auth/view/auth_wrapper.dart';
import 'package:fin_meats/features/auth/view/register_screen.dart';
import 'package:fin_meats/features/home/Blocs/address_bloc/address_bloc.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_bloc.dart';
import 'package:fin_meats/features/home/Blocs/home_bloc/home_event.dart';
import 'package:fin_meats/features/home/data/data_sources/home_services.dart';
import 'package:fin_meats/features/home/view/add_addresspage.dart';
import 'package:fin_meats/features/home/view/fish_detail_page.dart';
import 'package:fin_meats/features/home/view/home_screen.dart';
import 'package:fin_meats/features/auth/view/login_screen.dart';
import 'package:fin_meats/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeBloc(HomeServices())..add(LoadHomeData()),
        ),
        BlocProvider(create: (_) => AddressBloc()..add(GetUserAddressEvent())),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (_) => AuthWrapper());
            case '/login':
              return MaterialPageRoute(builder: (_) => LoginPage());
            case '/register':
              return MaterialPageRoute(builder: (_) => RegisterPage());
            case '/home':
              return MaterialPageRoute(builder: (_) => const HomeScreen());
            case '/addAddress':
              return MaterialPageRoute(builder: (_) => const AddAddressPage());
            case '/fishDetail':
              final args = settings.arguments as Map<String, dynamic>;
              return MaterialPageRoute(
                builder: (_) => FishDetailPage(
                  imageUrl: args['imageUrl'],
                  starCount: args['starCounts'],
                  price:args[ 'price'],
                  fishName: args['fishName'],
                  weight: args['weight'],
                ),
              );
            default:
              return null;
          }
        },
        theme: ThemeData(
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
            titleTextStyle: TextStyle(color: Colors.black, fontSize: 20),
          ),
          scaffoldBackgroundColor: Colors.grey.shade100,
          textTheme: TextTheme(
            bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            bodyMedium: TextStyle(fontSize: 16),
            bodySmall: TextStyle(fontSize: 14),
            titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            labelLarge: TextStyle(fontSize: 14, letterSpacing: 1.2),
          ),
        ),
      ),
    );
  }
}
