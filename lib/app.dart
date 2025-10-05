import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/auth/data/firebase_auth_repo.dart';
import 'package:my_note_app/features/auth/presentation/pages/auth_page.dart';
import 'package:my_note_app/features/note/data/firebase_note_repo.dart';
import 'package:my_note_app/features/note/presentation/cubits/note_cubit.dart';
import 'features/auth/presentation/cubits/auth_cubit.dart';
import 'features/auth/presentation/cubits/auth_state.dart';
import 'features/note/presentation/pages/home_page.dart';
import 'themes/theme_cubit.dart';

/*
Repository for Database:
-firebase

Bloc Provider for state management:
-auth

Check auth state:
-if logged in, go to home page
-if not logged in, go to login page
*/

class MyApp extends StatelessWidget {

  final authRepo = FirebaseAuthRepo(); 
  final noteRepo = FirebaseNoteRepo();

  MyApp({super.key});

  

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        //auth cubit
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(authRepo)..checkAuth(),
        ),
        //note cubit
        BlocProvider<NoteCubit>(
          create: (context) => NoteCubit(noteRepo),
        ),
        //theme cubit
        BlocProvider(
          create: (context) => ThemeCubit(),
        ),
      ], 
      child: BlocBuilder<ThemeCubit,ThemeData>(
        builder: (context, currentTheme) =>  MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: currentTheme,
        home: BlocConsumer<AuthCubit, AuthState>(
          builder: (context, authstate) {
            if (authstate is Unauthenticated){
              return const AuthPage();
            }

            if (authstate is Authenticated){
              return const HomePage();
            }

            else{
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
          }, 
          listener: (context, authstate){
            if (authstate is AuthError){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(authstate.message),
                  duration: const Duration(seconds: 2),
                ),
              );
            }
          }
          )
      ) 
      )
    );
  }
}