import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/DB/firebase/api/api_client.dart';
import 'package:laza_ecommerce/features/cubit/apiLogic.dart';
import 'package:laza_ecommerce/features/cubit/cart_cubit.dart';
import 'package:laza_ecommerce/features/cubit/logic.dart';
import 'package:laza_ecommerce/DB/firebase/auth_repository.dart';
import 'package:laza_ecommerce/firebase_options.dart';
import 'package:laza_ecommerce/features/cubit/user_cubit.dart';
import 'package:laza_ecommerce/features/cubit/order_cubit.dart';
import 'package:laza_ecommerce/screens/splashscrren.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  
  final dio = Dio();
  final apiClient = ApiClient(dio);

  try {
    final products = await apiClient.getProducts();

    print(" ${products.length}");
    print(" ${products[0].title}");
  } catch (e) {
    print("$e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(AuthRepository()),
        ),
        BlocProvider<ProductsCubit>(
          create: (context) => ProductsCubit(ApiClient(Dio())),
        ),
        BlocProvider<CartCubit>(
          create: (context) => CartCubit(),
        ),
        BlocProvider<UserCubit>(
          create: (context) {
            final userCubit = UserCubit();
            final authRepo = AuthRepository();
            authRepo.getCurrentUser().then((currentUser) {
              if (currentUser != null) {
                userCubit.loadUser(currentUser);
              }
            });
            return userCubit;
          },
        ),
        BlocProvider<OrderCubit>(
          create: (context) => OrderCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}
